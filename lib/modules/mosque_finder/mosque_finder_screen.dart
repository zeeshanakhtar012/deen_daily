import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_map/flutter_map.dart';
import '../../../core/constants/color_constants.dart';
import '../../../themes/app_typography.dart';
import '../../../widgets/common/premium_button.dart';
import 'mosque_finder_controller.dart';

class MosqueFinderScreen extends GetView<MosqueFinderController> {
  const MosqueFinderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBg,
      appBar: AppBar(
        title: Text("Mosque Finder", style: AppTypography.h3.copyWith(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 20),
          onPressed: () => Get.back(),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.userLocation.value == null) {
          return const Center(child: CircularProgressIndicator());
        }
        
        if (controller.userLocation.value == null) {
          return Center(
            child: Text("Location access is required.", style: AppTypography.body1.copyWith(color: Colors.white70)),
          );
        }

        return Column(
          children: [
            Expanded(
              flex: 5,
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
                child: FlutterMap(
                  options: MapOptions(
                    initialCenter: controller.userLocation.value!,
                    initialZoom: 14.0,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.softmat.deen_daily',
                    ),
                    MarkerLayer(
                      markers: [
                        // User Location Marker
                        Marker(
                          point: controller.userLocation.value!,
                          width: 40,
                          height: 40,
                          child: const Icon(Icons.my_location, color: Colors.blue, size: 30),
                        ),
                        // Mosque Markers
                        ...controller.nearbyMosques.map((mosque) => Marker(
                          point: mosque.location,
                          width: 40,
                          height: 40,
                          child: const Icon(Icons.mosque, color: AppColors.primary, size: 30),
                        )),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 4,
              child: Container(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Nearby Mosques", style: AppTypography.h3.copyWith(color: Colors.white)),
                    SizedBox(height: 16.h),
                    Expanded(
                      child: ListView.builder(
                        itemCount: controller.nearbyMosques.length,
                        itemBuilder: (context, index) {
                          final mosque = controller.nearbyMosques[index];
                          return _buildMosqueCard(mosque);
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _buildMosqueCard(MosqueModel mosque) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.mosque_outlined, color: AppColors.primary),
          ),
          SizedBox(width: 16.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(mosque.name, style: AppTypography.body1.copyWith(color: Colors.white, fontWeight: FontWeight.bold)),
                SizedBox(height: 4.h),
                Text(mosque.address, style: AppTypography.caption.copyWith(color: Colors.white38)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text("${mosque.distance} km", style: AppTypography.body2.copyWith(color: AppColors.gold, fontWeight: FontWeight.bold)),
              SizedBox(height: 8.h),
              GestureDetector(
                onTap: () {
                  // Navigate logic
                },
                child: Text("Directions", style: AppTypography.caption.copyWith(color: AppColors.primary)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
