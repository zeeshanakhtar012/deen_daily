import 'package:get/get.dart';
import '../../data/models/zakat_model.dart';

class ZakatController extends GetxController {
  final RxInt currentStep = 1.obs;
  
  // Nisab configuration
  final RxString selectedNisabStandard = 'Gold'.obs;
  final RxDouble goldNisabValue = 5000.0.obs; // Placeholder, should be fetched from API
  final RxDouble silverNisabValue = 400.0.obs; // Placeholder

  // Assets
  final RxDouble cash = 0.0.obs;
  final RxDouble goldValue = 0.0.obs;
  final RxDouble silverValue = 0.0.obs;
  final RxDouble business = 0.0.obs;
  final RxDouble investments = 0.0.obs;
  final RxDouble receivables = 0.0.obs;

  // Liabilities
  final RxDouble debts = 0.0.obs;
  final RxDouble bills = 0.0.obs;

  // Results
  final Rxn<ZakatReportModel> finalReport = Rxn<ZakatReportModel>();

  void setStep(int step) {
    if (step >= 1 && step <= 4) {
      currentStep.value = step;
    }
  }

  void nextStep() {
    if (currentStep.value < 4) {
      currentStep.value++;
    } else {
      calculateZakat();
    }
  }

  void calculateZakat() {
    double totalAssets = cash.value + goldValue.value + silverValue.value + 
                         business.value + investments.value + receivables.value;
    double totalLiabilities = debts.value + bills.value;
    
    double netWealth = totalAssets - totalLiabilities;
    
    double currentNisab = selectedNisabStandard.value == 'Gold' 
        ? goldNisabValue.value 
        : silverNisabValue.value;

    bool nisabMet = netWealth >= currentNisab;
    double zakatAmount = nisabMet ? (netWealth * 0.025) : 0.0;

    finalReport.value = ZakatReportModel(
      year: DateTime.now().year,
      cash: cash.value,
      gold: goldValue.value,
      silver: silverValue.value,
      business: business.value,
      investments: investments.value,
      receivables: receivables.value,
      liabilities: totalLiabilities,
      netWealth: netWealth,
      zakatAmount: zakatAmount,
      nisabMet: nisabMet,
      calculatedAt: DateTime.now(),
    );
  }

  void saveReport() {
    if (finalReport.value != null) {
      // TODO: Save to Hive/Firestore via Repository
      Get.snackbar("Success", "Zakat report saved.", snackPosition: SnackPosition.BOTTOM);
    }
  }
}
