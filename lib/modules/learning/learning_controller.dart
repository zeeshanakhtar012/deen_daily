import 'package:get/get.dart';

class LessonModel {
  final String id;
  final String title;
  final String duration;
  final bool isCompleted;

  LessonModel({required this.id, required this.title, required this.duration, this.isCompleted = false});
}

class CourseModel {
  final String id;
  final String title;
  final String instructor;
  final String category;
  final int lessonCount;
  final double durationHours;
  final List<LessonModel> lessons;
  final double progress;

  CourseModel({
    required this.id,
    required this.title,
    required this.instructor,
    required this.category,
    required this.lessonCount,
    required this.durationHours,
    required this.lessons,
    this.progress = 0.0,
  });
}

class LearningController extends GetxController {
  final RxList<CourseModel> courses = <CourseModel>[].obs;
  final RxString selectedCategory = 'All'.obs;
  final RxDouble courseProgress = 0.0.obs;
  final RxList<CourseModel> filteredCourses = <CourseModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadCourses();
  }

  void loadCourses() {
    courses.assignAll([
      CourseModel(
        id: '1',
        title: 'Fundamentals of Aqeedah',
        instructor: 'Dr. Umar Faruq',
        category: 'Aqeedah',
        lessonCount: 12,
        durationHours: 6.5,
        progress: 0.4,
        lessons: [
          LessonModel(id: 'l1', title: 'Tawhid - The Oneness of Allah', duration: '25 min', isCompleted: true),
          LessonModel(id: 'l2', title: 'Understanding Allah\'s Names', duration: '30 min', isCompleted: true),
          LessonModel(id: 'l3', title: 'The Pillars of Iman', duration: '35 min'),
        ],
      ),
      CourseModel(
        id: '2',
        title: 'Fiqh of Worship',
        instructor: 'Sh. Nabeel Azam',
        category: 'Fiqh',
        lessonCount: 20,
        durationHours: 12.0,
        progress: 0.15,
        lessons: [
          LessonModel(id: 'l4', title: 'Introduction to Fiqh', duration: '20 min', isCompleted: true),
          LessonModel(id: 'l5', title: 'Taharah - Purity', duration: '40 min'),
        ],
      ),
      CourseModel(
        id: '3',
        title: 'The Life of the Prophet (PBUH)',
        instructor: 'Sh. Yusuf Ali',
        category: 'Seerah',
        lessonCount: 30,
        durationHours: 15.0,
        lessons: [
          LessonModel(id: 'l6', title: 'Pre-Islamic Arabia', duration: '30 min'),
        ],
      ),
      CourseModel(
        id: '4',
        title: 'Tafsir of Juz Amma',
        instructor: 'Dr. Aisha Rahman',
        category: 'Tafsir',
        lessonCount: 15,
        durationHours: 8.0,
        lessons: [
          LessonModel(id: 'l7', title: 'Surah Al-Fatiha', duration: '35 min'),
        ],
      ),
      CourseModel(
        id: '5',
        title: 'Arabic Grammar Essentials',
        instructor: 'Ust. Ibrahim Noor',
        category: 'Arabic',
        lessonCount: 25,
        durationHours: 14.0,
        progress: 0.1,
        lessons: [
          LessonModel(id: 'l8', title: 'The Alphabet & Pronunciation', duration: '25 min', isCompleted: true),
          LessonModel(id: 'l9', title: 'Nouns and Gender', duration: '30 min'),
        ],
      ),
    ]);
    filterCourses();
  }

  void selectCategory(String cat) {
    selectedCategory.value = cat;
    filterCourses();
  }

  void filterCourses() {
    if (selectedCategory.value == 'All') {
      filteredCourses.assignAll(courses);
    } else {
      filteredCourses.assignAll(courses.where((c) => c.category == selectedCategory.value));
    }
  }

  void startCourse(String id) {
    final course = courses.firstWhereOrNull((c) => c.id == id);
    if (course != null) {
      courseProgress.value = course.progress;
    }
  }

  void markLessonComplete(String courseId, String lessonId) {
    final courseIndex = courses.indexWhere((c) => c.id == courseId);
    if (courseIndex == -1) return;

    final lessonIndex = courses[courseIndex].lessons.indexWhere((l) => l.id == lessonId);
    if (lessonIndex == -1) return;

    final updatedLessons = [...courses[courseIndex].lessons];
    updatedLessons[lessonIndex] = LessonModel(
      id: updatedLessons[lessonIndex].id,
      title: updatedLessons[lessonIndex].title,
      duration: updatedLessons[lessonIndex].duration,
      isCompleted: true,
    );

    final completedCount = updatedLessons.where((l) => l.isCompleted).length;
    final newProgress = completedCount / updatedLessons.length;

    final updatedCourse = CourseModel(
      id: courses[courseIndex].id,
      title: courses[courseIndex].title,
      instructor: courses[courseIndex].instructor,
      category: courses[courseIndex].category,
      lessonCount: courses[courseIndex].lessonCount,
      durationHours: courses[courseIndex].durationHours,
      lessons: updatedLessons,
      progress: newProgress,
    );

    courses[courseIndex] = updatedCourse;
    courseProgress.value = newProgress;
    filterCourses();
  }
}
