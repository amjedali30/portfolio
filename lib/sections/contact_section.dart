import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:url_launcher/url_launcher.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../widgets/section_title.dart';
import '../utils/responsive.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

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
            title: "Get In Touch",
            subtitle: "Let's build something amazing together",
          ),
          const SizedBox(height: 60),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              _contactIcon(
                FontAwesomeIcons.envelope,
                "mailto:amjedaliktkl63@gmail.com",
              ),
              const SizedBox(width: 24),
              _contactIcon(
                FontAwesomeIcons.linkedin,
                "https://linkedin.com/in/amjad",
              ),
              const SizedBox(width: 24),
              _contactIcon(FontAwesomeIcons.phone, "tel:+919961624063"),
              const SizedBox(width: 24),
              _contactIcon(
                FontAwesomeIcons.whatsapp,
                "https://wa.me/919961624063",
              ),
            ],
          ),
          const SizedBox(height: 60),
          Text(
            "© 2024 Muhammad Amjad Ali P K. Built with Flutter.",
            style: AppTextStyles.caption,
          ),
        ],
      ),
    );
  }

  Widget _contactIcon(IconData icon, String url) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => launchUrl(Uri.parse(url)),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
          ),
          child: Icon(icon, color: AppColors.primary, size: 28),
        ),
      ),
    );
  }
}
