class ZakatCalculator {
  static const double goldNisabGrams = 85;
  static const double silverNisabGrams = 595;
  static const double zakatRate = 0.025;
  static double goldPricePerGram = 0;
  static double silverPricePerGram = 0;

  static double calculateNisabGold() {
    return goldNisabGrams * goldPricePerGram;
  }

  static double calculateNisabSilver() {
    return silverNisabGrams * silverPricePerGram;
  }

  static bool isNisabMet(double totalAssets, double nisabValue) {
    return totalAssets >= nisabValue;
  }

  static double calculateZakat(double netWealth) {
    return netWealth * zakatRate;
  }

  static void updatePrices({required double goldPerGram, required double silverPerGram}) {
    goldPricePerGram = goldPerGram;
    silverPricePerGram = silverPerGram;
  }
}
