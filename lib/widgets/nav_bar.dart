import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../utils/responsive.dart';

class NavBar extends StatelessWidget {
  final Function(int) onNavItemTap;
  const NavBar({super.key, required this.onNavItemTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("MUHAMMAD AMJAD ALI", style: AppTextStyles.h3),
          if (!Responsive.isMobile(context))
            Row(
              children: [
                _navItem("Home", 0),
                _navItem("Projects", 1),
                _navItem("Skills", 2),
                _navItem("Experience", 3),
                _navItem("Contact", 4),
              ],
            )
          else
            IconButton(
              icon: const Icon(Icons.menu, color: AppColors.textPrimary),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
        ],
      ),
    );
  }

  Widget _navItem(String title, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextButton(
        onPressed: () => onNavItemTap(index),
        child: Text(
          title,
          style: AppTextStyles.body.copyWith(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
