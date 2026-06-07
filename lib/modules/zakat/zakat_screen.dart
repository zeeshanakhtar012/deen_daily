import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/constants/color_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/premium_button.dart';
import '../../../widgets/common/glass_card.dart';
import 'zakat_controller.dart';

class ZakatScreen extends GetView<ZakatController> {
  const ZakatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Text("Zakat Calculator", style: AppTypography.h3.copyWith(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        if (controller.finalReport.value != null) {
          return _buildResultsView();
        }
        return Column(
          children: [
            _buildProgressBar(),
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(24.w),
                child: _buildCurrentStep(),
              ),
            ),
            _buildBottomNav(),
          ],
        );
      }),
    );
  }

  Widget _buildProgressBar() {
    return Container(
      height: 4.h,
      width: double.infinity,
      color: Colors.white10,
      child: FractionallySizedBox(
        alignment: Alignment.centerLeft,
        widthFactor: controller.currentStep.value / 4,
        child: Container(color: AppColors.primary),
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (controller.currentStep.value) {
      case 1:
        return _buildNisabStep();
      case 2:
        return _buildAssetsStep();
      case 3:
        return _buildLiabilitiesStep();
      default:
        return const SizedBox();
    }
  }

  Widget _buildNisabStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Step 1: Nisab Standard", style: AppTypography.h2.copyWith(color: Colors.white)),
        SizedBox(height: 8.h),
        Text("Select the standard to determine your Zakat threshold.", style: AppTypography.body2.copyWith(color: Colors.white70)),
        SizedBox(height: 32.h),
        _buildRadioOption("Gold", "87.48 grams", controller.goldNisabValue.value),
        SizedBox(height: 16.h),
        _buildRadioOption("Silver", "612.36 grams", controller.silverNisabValue.value),
      ],
    );
  }

  Widget _buildRadioOption(String title, String description, double value) {
    final isSelected = controller.selectedNisabStandard.value == title;
    return GestureDetector(
      onTap: () => controller.selectedNisabStandard.value = title,
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: AppColors.darkCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isSelected ? AppColors.primary : Colors.white10),
        ),
        child: Row(
          children: [
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
              color: isSelected ? AppColors.primary : Colors.white38,
            ),
            SizedBox(width: 16.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTypography.body1.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                  Text(description, style: AppTypography.caption.copyWith(color: Colors.white70)),
                ],
              ),
            ),
            Text("\$${value.toStringAsFixed(2)}", style: AppTypography.h3.copyWith(color: AppColors.gold)),
          ],
        ),
      ),
    );
  }

  Widget _buildAssetsStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Step 2: Zakatable Assets", style: AppTypography.h2.copyWith(color: Colors.white)),
        SizedBox(height: 8.h),
        Text("Enter the value of wealth you have owned for one full lunar year.", style: AppTypography.body2.copyWith(color: Colors.white70)),
        SizedBox(height: 32.h),
        _buildInputField("Cash & Bank Balances", (val) => controller.cash.value = val),
        _buildInputField("Gold Value", (val) => controller.goldValue.value = val),
        _buildInputField("Silver Value", (val) => controller.silverValue.value = val),
        _buildInputField("Business Inventory", (val) => controller.business.value = val),
        _buildInputField("Investments/Shares", (val) => controller.investments.value = val),
        _buildInputField("Money Owed to You", (val) => controller.receivables.value = val),
      ],
    );
  }

  Widget _buildLiabilitiesStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Step 3: Deductible Liabilities", style: AppTypography.h2.copyWith(color: Colors.white)),
        SizedBox(height: 8.h),
        Text("Enter immediate debts and bills that are due now.", style: AppTypography.body2.copyWith(color: Colors.white70)),
        SizedBox(height: 32.h),
        _buildInputField("Immediate Debts", (val) => controller.debts.value = val),
        _buildInputField("Bills Due", (val) => controller.bills.value = val),
      ],
    );
  }

  Widget _buildInputField(String label, Function(double) onChanged) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: AppTypography.caption.copyWith(color: Colors.white70)),
          SizedBox(height: 8.h),
          Container(
            decoration: BoxDecoration(
              color: AppColors.darkCard,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white10),
            ),
            child: TextField(
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.attach_money, color: Colors.white38),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              ),
              onChanged: (val) => onChanged(double.tryParse(val) ?? 0.0),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: BoxDecoration(
        color: AppColors.darkBg,
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.2), blurRadius: 10, offset: const Offset(0, -5)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (controller.currentStep.value > 1)
            TextButton(
              onPressed: () => controller.setStep(controller.currentStep.value - 1),
              child: Text("Back", style: AppTypography.body1.copyWith(color: Colors.white70)),
            )
          else
            const SizedBox(),
          PremiumButton(
            text: controller.currentStep.value == 3 ? "Calculate Zakat" : "Next",
            width: 160.w,
            onPressed: controller.nextStep,
          ),
        ],
      ),
    );
  }

  Widget _buildResultsView() {
    final report = controller.finalReport.value!;
    return SingleChildScrollView(
      padding: EdgeInsets.all(24.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Zakat Summary", style: AppTypography.h2.copyWith(color: Colors.white)),
          SizedBox(height: 24.h),
          GlassCard(
            child: Column(
              children: [
                _buildResultRow("Total Zakatable Assets", report.netWealth + report.liabilities),
                _buildResultRow("Total Liabilities", -report.liabilities, isDeduction: true),
                const Divider(color: Colors.white10, height: 32),
                _buildResultRow("Net Zakatable Wealth", report.netWealth, isBold: true),
              ],
            ),
          ),
          SizedBox(height: 24.h),
          Container(
            padding: EdgeInsets.all(24.w),
            decoration: BoxDecoration(
              gradient: report.nisabMet ? AppColors.primaryGradient : AppColors.darkGradient,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: report.nisabMet ? Colors.transparent : Colors.white10),
            ),
            child: Column(
              children: [
                Text(
                  report.nisabMet ? "Your Zakat is Due" : "Nisab Not Met",
                  style: AppTypography.caption.copyWith(color: Colors.white70),
                ),
                SizedBox(height: 8.h),
                Text(
                  "\$${report.zakatAmount.toStringAsFixed(2)}",
                  style: AppTypography.h1.copyWith(color: report.nisabMet ? Colors.white : Colors.white38, fontSize: 40.sp),
                ),
                if (!report.nisabMet) ...[
                  SizedBox(height: 8.h),
                  Text("Your wealth is below the Nisab threshold.", style: AppTypography.caption.copyWith(color: Colors.white54)),
                ]
              ],
            ),
          ),
          SizedBox(height: 40.h),
          if (report.nisabMet)
            PremiumButton(
              text: "Pay Zakat Now",
              onPressed: () {
                // TODO: Integrate payment/charity link
              },
            ),
          SizedBox(height: 16.h),
          Center(
            child: TextButton(
              onPressed: () {
                controller.saveReport();
                Get.back();
              },
              child: Text("Save & Close", style: AppTypography.body1.copyWith(color: Colors.white70)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultRow(String label, double amount, {bool isDeduction = false, bool isBold = false}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTypography.body2.copyWith(
              color: isBold ? Colors.white : Colors.white70,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            "${isDeduction ? '-' : ''}\$${amount.abs().toStringAsFixed(2)}",
            style: AppTypography.body1.copyWith(
              color: isDeduction ? AppColors.error : (isBold ? AppColors.gold : Colors.white),
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
