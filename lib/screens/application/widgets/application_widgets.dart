import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:volnuteer/screens/assign/assign_screens.dart';
import 'package:volnuteer/screens/places/places_screen.dart';
import 'package:volnuteer/screens/tasks/tasks_screen.dart';
import 'package:volnuteer/screens/volunteers/volunteers_screen.dart';

import '../../../common/values/colors.dart';
import '../../dashborad/dashboard_screen.dart';

Widget profileIcon() {
  return Container(
    width: 32.w,
    height: 32.h,
    margin: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
    alignment: AlignmentDirectional.bottomEnd,
    padding: EdgeInsetsDirectional.only(end: 2.w),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(16.r),
      border: Border.all(color: Color(0xFFE5E7EB)),
      image: DecorationImage(image: AssetImage('assets/images/profile.jpg')),
    ),
    child: Container(
      width: 10.w,
      height: 10.h,
      decoration: BoxDecoration(
        color: Colors.green,
        borderRadius: BorderRadius.circular(5.r),
        border: Border.all(color: Colors.white),
      ),
    ),
  );
}

Widget buildScreen(int index) {
  List<Widget> _screens = [
    DashboardScreen(),
    PlacesScreen(),
    TasksScreen(),
    VolunteersScreen(),
    AssignScreen(),
  ];
  return _screens[index];
}

var bottomTabs = [
  bottomNavBarItem('DashBoard', Icons.dashboard),
  bottomNavBarItem('Places', Icons.place),
  bottomNavBarItem('Tasks', Icons.assignment_outlined),
  bottomNavBarItem('Volunteers', Icons.group),
  bottomNavBarItem('Assign', Icons.link),
];
BottomNavigationBarItem bottomNavBarItem(String label, IconData icon) {
  return BottomNavigationBarItem(
    label: label,
    icon: Icon(icon, size: 18, color: AppColors.primaryThirdElementText),
    activeIcon: Icon(icon, color: AppColors.primaryElement, size: 18),
  );
}
