import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:volnuteer/screens/assign/widgets/assign_card_widget.dart';

import '../../common/values/colors.dart';
import '../../common/values/styles.dart';
import '../../common/widgets/app_widgets.dart';
import '../../common/widgets/custom_button.dart';
import '../../models/volunteer.dart';

class AssignScreen extends StatefulWidget {
  const AssignScreen({Key? key}) : super(key: key);

  @override
  State<AssignScreen> createState() => _AssignScreenState();
}

class _AssignScreenState extends State<AssignScreen> {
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Assignments', style: AppStyles().font24BlackBold),
                  CustomButton(onTap: () {}, icon: Icons.link, label: 'Assign'),
                ],
              ),
              SizedBox(height: 24.h),
              buildSearchBar(
                hintText: 'Search assignmets...',
                onChange: (value) {
                  setState(() {
                    print(value);
                  });
                },
              ),
              SizedBox(height: 16.h),
              ListView.builder(
                itemCount: 3,
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return AssignCard(volunteer: volunteers[index]);
                  // /
                },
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
