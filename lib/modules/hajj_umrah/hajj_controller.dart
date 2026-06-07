import 'package:get/get.dart';

class RitualStep {
  final int stepNumber;
  final String title;
  final String description;
  final String? arabicDua;
  final String? translation;
  final bool isCompleted;

  RitualStep({
    required this.stepNumber,
    required this.title,
    required this.description,
    this.arabicDua,
    this.translation,
    this.isCompleted = false,
  });
}

class HajjController extends GetxController {
  final RxString selectedMode = 'hajj'.obs;
  final RxList<RitualStep> steps = <RitualStep>[].obs;
  final RxInt currentStep = 0.obs;

  @override
  void onInit() {
    super.onInit();
    loadSteps();
  }

  void selectMode(String mode) {
    selectedMode.value = mode;
    currentStep.value = 0;
    loadSteps();
  }

  void loadSteps() {
    // TODO: Load steps from repository/API based on selectedMode
  }

  void nextStep() {
    if (currentStep.value < steps.length - 1) {
      currentStep.value++;
    }
  }

  void prevStep() {
    if (currentStep.value > 0) {
      currentStep.value--;
    }
  }

  void markStepComplete(int index) {
    if (index < steps.length) {
      final updated = steps[index];
      steps[index] = RitualStep(
        stepNumber: updated.stepNumber,
        title: updated.title,
        description: updated.description,
        arabicDua: updated.arabicDua,
        translation: updated.translation,
        isCompleted: !updated.isCompleted,
      );
      steps.refresh();
    }
  }
}
