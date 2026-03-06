import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:volnuteer/models/volunteer.dart';
import 'package:volnuteer/screens/volunteers/widgets/volunteer_card_widget.dart';

import '../../common/values/colors.dart';
import '../../common/values/styles.dart';
import '../../common/widgets/app_widgets.dart';

class VolunteersScreen extends StatefulWidget {
  const VolunteersScreen({Key? key}) : super(key: key);

  @override
  State<VolunteersScreen> createState() => _VolunteersScreenState();
}

class _VolunteersScreenState extends State<VolunteersScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primaryBackground,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildTitleOfScreen(
                title: 'Volunteers',
                onTap: () {
                  //TODO: handle add
                },
              ),
              SizedBox(height: 24.h),
              buildSearchBar(
                hintText: 'Search volunteers...',
                onChange: (value) {
                  setState(() {
                    print(value);
                  });
                },
              ),
              SizedBox(height: 24.h),
              ListView.builder(
                itemCount: 3,
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return VolunteerCard(
                    volunteer: volunteers[index],
                    onEdit: () {},
                    onDelete: () {},
                  );
                  // /
                },
                //     VolunteerCard(
                //   task: tasks[index],
                //   onEdit: () {
                //     //TODO:handel click
                //   },
                //   onDelete: () {},
                // );
              ),
              buildPagesNavigator(),
            ],
          ),
        ),
      ),
    );
  }

  //TODO: handel errors here
  int _currentPageNumber = 1;
  bool _isPrevEnable = false;
  bool _isNextEnable = true;
  int _maxPageNumber = 5;
  Widget buildPagesNavigator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              _currentPageNumber -= 1;
            });
          },
          child: Container(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 16.w,
              vertical: 8.w,
            ),
            decoration: BoxDecoration(
              color: Color(0xFFE5E7EB),
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: Text(
              'Previous',
              style: AppStyles().font14GreyRegular.copyWith(
                color: _isPrevEnable
                    ? Color(0xFF495057)
                    : Color(0xFF495057).withOpacity(0.5),
              ),
            ),
          ),
        ),
        SizedBox(width: 8.w),
        Container(
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: 16.w,
            vertical: 8.w,
          ),
          decoration: BoxDecoration(
            color: AppColors.primaryBlue2Text,
            borderRadius: BorderRadius.circular(6.r),
          ),
          child: Text(
            '${_currentPageNumber}',
            style: AppStyles().font14GreyRegular.copyWith(color: Colors.white),
          ),
        ),
        SizedBox(width: 8.w),
        GestureDetector(
          onTap: () {
            setState(() {
              _currentPageNumber += 1;
              if (_currentPageNumber > 1) {
                _isPrevEnable = true;
              }
              if (_maxPageNumber == _currentPageNumber) {
                _isNextEnable = false;
              }
            });
          },
          child: Container(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 16.w,
              vertical: 8.w,
            ),
            decoration: BoxDecoration(
              color: Color(0xFFE5E7EB),
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: Text(
              'Next',
              style: AppStyles().font14GreyRegular.copyWith(
                color: _isNextEnable
                    ? Color(0xFF495057)
                    : Color(0xFF495057).withOpacity(0.5),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
