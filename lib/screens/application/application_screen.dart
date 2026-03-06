import 'package:flutter/material.dart';
import 'package:flutter_advanced_drawer/flutter_advanced_drawer.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:volnuteer/common/values/styles.dart';
import 'package:volnuteer/common/widgets/app_widgets.dart';
import 'package:volnuteer/screens/application/widgets/application_widgets.dart';
import 'package:volnuteer/screens/application/widgets/drawer_list_tile_widget.dart';

import '../../common/values/colors.dart';

class ApplicationScreen extends StatefulWidget {
  const ApplicationScreen({super.key});

  @override
  State<ApplicationScreen> createState() => _ApplicationScreenState();
}

class _ApplicationScreenState extends State<ApplicationScreen> {
  int index = 0;
  final _advancedDrawerController = AdvancedDrawerController();
  int selectedDrawerIndex = 0; // -1 = لا شيء محدد

  Widget buildDrawer() {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            Text('Volunteer Mgt', style: AppStyles().font20BlackBold),
            SizedBox(height: 16.h),
            Divider(height: 1, color: Colors.grey.shade300),
            DrawerListTile(
              title: 'Dashboard',
              icon: Icons.dashboard,
              isSelected: selectedDrawerIndex == 0,
              onTap: () {
                setState(() {
                  selectedDrawerIndex = 0;
                  index = 0;
                });
                _advancedDrawerController.hideDrawer();
              },
            ),
            DrawerListTile(
              title: 'Places',
              icon: Icons.place,
              isSelected: selectedDrawerIndex == 1,
              onTap: () {
                setState(() {
                  selectedDrawerIndex = 1;
                  index = 1;
                });
                _advancedDrawerController.hideDrawer();
              },
            ),
            DrawerListTile(
              title: 'Tasks',
              icon: Icons.assignment,
              isSelected: selectedDrawerIndex == 2,
              onTap: () {
                setState(() {
                  selectedDrawerIndex = 2;
                  index = 2;
                });
                _advancedDrawerController.hideDrawer();
              },
            ),
            DrawerListTile(
              title: 'Volunteers',
              icon: Icons.group,
              isSelected: selectedDrawerIndex == 3,
              onTap: () {
                setState(() {
                  selectedDrawerIndex = 3;
                  index = 3;
                });
                _advancedDrawerController.hideDrawer();
              },
            ),
            DrawerListTile(
              title: 'Assignments',
              icon: Icons.link,
              isSelected: selectedDrawerIndex == 4,
              onTap: () {
                setState(() {
                  selectedDrawerIndex = 4;
                  index = 4;
                });
                _advancedDrawerController.hideDrawer();
              },
            ),
            SizedBox(height: 16.h),
            DrawerListTile(
              title: 'Log Out',
              icon: Icons.logout,
              isSelected: selectedDrawerIndex == 5,
              onTap: () {
                setState(() {
                  selectedDrawerIndex = 5;
                  _advancedDrawerController.hideDrawer();

                  //TODO: LOGOUT
                });
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: Color(0xFFE2E8F0), // اللون اللي حددته
            width: 1, // سماكة 1px
          ),
        ),
      ),
      child: BottomNavigationBar(
        backgroundColor: Colors.white,
        //TODO:handle padding of content
        items: bottomTabs,
        onTap: (value) {
          setState(() {
            index = value;
            selectedDrawerIndex = value;
          });
        },
        currentIndex: index,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.w500),
        unselectedLabelStyle: TextStyle(fontWeight: FontWeight.w500),
        showUnselectedLabels: true,
        selectedFontSize: 10.sp,
        selectedItemColor: AppColors.primaryElement,
        unselectedItemColor: AppColors.primaryThirdElementText,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AdvancedDrawer(
      //TODO: اعمل الخفية لونها رمادي للعناصر عند الضغط
      backdropColor: Colors.white,
      openScale: 0.9,
      controller: _advancedDrawerController,
      drawer: buildDrawer(),
      child: Scaffold(
        backgroundColor: AppColors.primaryBackground,
        appBar: buildAppBar(_advancedDrawerController),
        body: buildScreen(index),
        bottomNavigationBar: buildBottomNavBar(),
      ),
    );
  }
}
