import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../widgets/nav_bar.dart';
import '../sections/hero_section.dart';
import '../sections/projects_section.dart';
import '../sections/skills_section.dart';
import '../sections/experience_section.dart';
import '../sections/contact_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ScrollController _scrollController = ScrollController();
  final List<GlobalKey> _keys = List.generate(5, (_) => GlobalKey());

  void _scrollToIndex(int index) {
    final context = _keys[index].currentContext;
    if (context != null) {
      Scrollable.ensureVisible(
        context,
        duration: const Duration(seconds: 1),
        curve: Curves.easeInOutQuart,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      endDrawer: Drawer(
        backgroundColor: AppColors.surface,
        child: ListView(
          padding: const EdgeInsets.symmetric(vertical: 40),
          children: [
            _drawerItem("Home", 0),
            _drawerItem("Projects", 1),
            _drawerItem("Skills", 2),
            _drawerItem("Experience", 3),
            _drawerItem("Contact", 4),
          ],
        ),
      ),
      body: Stack(
        children: [
          // Background Gradient
          Positioned(
            top: -100,
            right: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withOpacity(0.1),
              ),
            ),
          ),
          Positioned(
            bottom: -100,
            left: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.accent.withOpacity(0.1),
              ),
            ),
          ),
          // Content
          Column(
            children: [
              NavBar(onNavItemTap: _scrollToIndex),
              Expanded(
                child: ListView(
                  controller: _scrollController,
                  children: [
                    HeroSection(
                      key: _keys[0],
                      onViewProjects: () => _scrollToIndex(1),
                    ),
                    ProjectsSection(key: _keys[1]),
                    SkillsSection(key: _keys[2]),
                    ExperienceSection(key: _keys[3]),
                    ContactSection(key: _keys[4]),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(String title, int index) {
    return ListTile(
      title: Text(title, style: AppTextStyles.bodyBold),
      onTap: () {
        Navigator.pop(context);
        _scrollToIndex(index);
      },
    );
  }
}
