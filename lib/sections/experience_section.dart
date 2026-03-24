import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../models/experience_model.dart';
import '../widgets/section_title.dart';
import '../utils/responsive.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.isMobile(context) ? 24 : 80,
        vertical: 80,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(
            title: "Work Experience",
            subtitle: "My professional journey in mobile development",
          ),
          const SizedBox(height: 60),
          ...experiences.map((exp) => _experienceItem(context, exp)).toList(),
        ],
      ),
    );
  }

  Widget _experienceItem(BuildContext context, ExperienceModel exp) {
    return Container(
      margin: const EdgeInsets.only(bottom: 32),
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.glassBorder),
      ),
      child: Responsive(
        mobile: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(exp),
            const SizedBox(height: 16),
            Text(exp.description, style: AppTextStyles.body),
          ],
        ),
        desktop: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 1, child: _header(exp)),
            const SizedBox(width: 40),
            Expanded(
              flex: 2,
              child: Text(exp.description, style: AppTextStyles.body),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(ExperienceModel exp) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          exp.title,
          style: AppTextStyles.h3.copyWith(color: AppColors.primary),
        ),
        const SizedBox(height: 4),
        Text(exp.company, style: AppTextStyles.bodyBold),
        const SizedBox(height: 4),
        Text(exp.period, style: AppTextStyles.caption),
      ],
    );
  }
}
