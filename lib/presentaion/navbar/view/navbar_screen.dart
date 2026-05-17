import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:todo/core/resources/constant/style_manager.dart';

import '../../../../core/resources/constant/color_manager.dart';

class NavbarScreen extends StatefulWidget {
  const NavbarScreen({super.key});

  @override
  State<NavbarScreen> createState() => _NavbarScreenState();
}

class _NavbarScreenState extends State<NavbarScreen> {
  int _selectedScreen = 0;

  final List<Widget> _navigationScreen = [
    const Center(
      child: Text("ToDo Screen", style: TextStyle(color: Colors.white)),
    ),
    const Center(
      child: Text("Add Screen", style: TextStyle(color: Colors.white)),
    ),
    const Center(
      child: Text("Profile Screen", style: TextStyle(color: Colors.white)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primary,
      extendBody: true,
      body: _navigationScreen[_selectedScreen],

      bottomNavigationBar: Container(
        height: 60.h,
        margin: EdgeInsets.fromLTRB(12.w, 0, 12.w, 20.h),
        padding: EdgeInsets.symmetric(horizontal: 8.w),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(999.r),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(3, (index) {
            IconData icon = Icons.home_filled;
            String label = "";

            switch (index) {
              case 0:
                icon = Icons.home_filled;
                label = "ToDo";
                break;
              case 1:
                icon = Icons.add_circle_outline;
                label = "Add";
                break;
              case 2:
                icon = Icons.person_outline;
                label = "Profile";
                break;
            }
            return _buildNavItem(index, icon, label);
          }),
        ),
      ),
    );
  }

  Widget _buildNavItem(int index, IconData icon, String label) {
    bool isSelected = _selectedScreen == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedScreen = index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
        decoration: BoxDecoration(
          color: isSelected ? ColorManager.red : Colors.transparent,
          borderRadius: BorderRadius.circular(999.r),
        ),
        child: AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.white : ColorManager.black200,
                size: 20.sp,
              ),
              if (isSelected) ...[
                SizedBox(width: 6.w),
                Text(
                  label,
                  style: getRegularStyle14_400(color: ColorManager.whiteColor),
                ),
                SizedBox(width: 4.w),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
