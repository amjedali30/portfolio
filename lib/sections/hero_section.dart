import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../utils/responsive.dart';

class HeroSection extends StatelessWidget {
  final VoidCallback onViewProjects;
  const HeroSection({super.key, required this.onViewProjects});

  @override
  Widget build(BuildContext context) {
    final bool isMobile = Responsive.isMobile(context);

    return Container(
      height: MediaQuery.of(context).size.height - 80,
      padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 80),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Hi, I am",
            style: AppTextStyles.h3.copyWith(color: AppColors.primary),
          ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2),
          const SizedBox(height: 12),
          Text(
            "MUHAMMAD AMJAD ALI P K",
            style: AppTextStyles.h1.copyWith(
              fontSize: isMobile ? 30 : 60,
              height: 1,
            ),
          ).animate().fadeIn(delay: 200.ms, duration: 600.ms).scale(),
          const SizedBox(height: 12),
          Text(
                "FLUTTER DEVELOPER",
                style: AppTextStyles.h2.copyWith(
                  color: AppColors.accent,
                  fontSize: isMobile ? 24 : 36,
                ),
              )
              .animate()
              .fadeIn(delay: 400.ms, duration: 600.ms)
              .slideX(begin: 0.2),
          const SizedBox(height: 24),
          SizedBox(
            width: isMobile ? double.infinity : 600,
            child: Text(
              "Building scalable and high-performance mobile applications that provide exceptional user experiences.",
              style: AppTextStyles.body.copyWith(fontSize: 18),
            ),
          ).animate().fadeIn(delay: 600.ms, duration: 600.ms),
          const SizedBox(height: 48),
          ElevatedButton(
                onPressed: onViewProjects,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 24,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  "View Projects",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              )
              .animate()
              .fadeIn(delay: 800.ms, duration: 600.ms)
              .slideY(begin: 0.5),
        ],
      ),
    );
  }
}
