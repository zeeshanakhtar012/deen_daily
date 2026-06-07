import 'package:get/get.dart';

class FamilyMember {
  final String uid;
  final String name;
  final String? avatar;
  final String role;
  final int prayerProgress;
  final int prayerTotal;
  final int quranPages;
  final int duasRecited;

  FamilyMember({
    required this.uid,
    required this.name,
    this.avatar,
    required this.role,
    this.prayerProgress = 0,
    this.prayerTotal = 5,
    this.quranPages = 0,
    this.duasRecited = 0,
  });
}

class FamilyGoal {
  final String id;
  final String title;
  final double progress;
  final String unit;

  FamilyGoal({
    required this.id,
    required this.title,
    required this.progress,
    required this.unit,
  });
}

class FamilyController extends GetxController {
  final RxList<FamilyMember> members = <FamilyMember>[].obs;
  final RxString familyCode = "".obs;
  final RxString familyName = "".obs;
  final RxList<FamilyGoal> goals = <FamilyGoal>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFamily();
  }

  void loadFamily() {
    // TODO: Load from repository/API
  }

  void addMember(String code) {
    // TODO: Join family via code
  }

  void removeMember(String uid) {
    // TODO: Remove member via repository/API
  }

  void createFamily(String name) {
    // TODO: Create family via repository/API
  }
}
