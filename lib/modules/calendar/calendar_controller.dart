import 'package:get/get.dart';

class CalendarEvent {
  final String id;
  final String title;
  final DateTime date;
  final ColorType color;
  final String? description;

  CalendarEvent({
    required this.id,
    required this.title,
    required this.date,
    required this.color,
    this.description,
  });
}

enum ColorType { red, green, gold, blue, orange }

class CalendarController extends GetxController {
  final RxList<CalendarEvent> events = <CalendarEvent>[].obs;
  final Rx<DateTime> selectedDate = DateTime.now().obs;
  final RxInt currentMonth = DateTime.now().month.obs;
  final RxInt currentYear = DateTime.now().year.obs;

  @override
  void onInit() {
    super.onInit();
    loadEvents();
  }

  void loadEvents() {
    // TODO: Load from repository/API
  }

  void nextMonth() {
    if (currentMonth.value == 12) {
      currentMonth.value = 1;
      currentYear.value++;
    } else {
      currentMonth.value++;
    }
  }

  void prevMonth() {
    if (currentMonth.value == 1) {
      currentMonth.value = 12;
      currentYear.value--;
    } else {
      currentMonth.value--;
    }
  }

  void selectDate(DateTime date) {
    selectedDate.value = date;
  }
}
