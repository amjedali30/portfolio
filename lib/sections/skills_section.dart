import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../widgets/section_title.dart';
import '../utils/responsive.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> skills = [
      "Dart",
      "Flutter",
      "PhonePe Integration",
      "Razorpay Integration",
      "OOP",
      "Provider",
      "Git",
      "Firebase",
      "MySQL",
      "SQFLite",
      "REST API",
      "SharedPreference",
      "GitHub",
      "SDLC",
    ];

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.isMobile(context) ? 24 : 80,
        vertical: 80,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            title: "My Skills",
            subtitle: "Technical expertise and tools I use frequently",
          ),
          const SizedBox(height: 60),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: skills.map((skill) => _skillChip(skill)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _skillChip(String skill) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.glassBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        skill,
        style: AppTextStyles.bodyBold.copyWith(color: AppColors.textPrimary),
      ),
    );
  }
}
