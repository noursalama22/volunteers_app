import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:volnuteer/common/values/styles.dart';
import 'package:volnuteer/models/place.dart';
import 'package:volnuteer/screens/places/widgets/places_card_widget.dart';

import '../../common/values/colors.dart';
import '../../common/widgets/app_widgets.dart';
import 'add_new_place_screen.dart';

class PlacesScreen extends StatefulWidget {
  const PlacesScreen({Key? key}) : super(key: key);

  @override
  State<PlacesScreen> createState() => _PlacesScreenState();
}

class _PlacesScreenState extends State<PlacesScreen> {
  //List<Place> placesList = places;
  late TextEditingController _searchTextEditingController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _searchTextEditingController = TextEditingController();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _searchTextEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          //TODO:navigation
        },
        backgroundColor: AppColors.primaryElement,
        shape: CircleBorder(),
        child: Icon(Icons.add, color: Colors.white),
      ),
      backgroundColor: AppColors.primaryBackground,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              buildTitleOfScreen(
                title: 'Places',
                onTap: () {
                  //TODO: handle add
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const AddNewPlaceScreen(),
                    ),
                  );
                },
              ),
              SizedBox(height: 24.h),
              buildSearchBar(
                hintText: 'Search places...',
                onChange: (value) {
                  setState(() {
                    print(value);
                  });
                },
              ),
              SizedBox(height: 24.h),
              ListView.builder(
                shrinkWrap: true,
                itemCount: 4,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return PlacesCard(
                    place: places[index],
                    onEdit: () {},
                    onDelete: () {},
                  );
                },
              ),
              SizedBox(height: 24.h),
              buildPagesNavigator(),
            ],
          ),
        ),
      ),
    );
  }

  /*
class AppPagination extends StatelessWidget {
  final int currentPage;
  final Function(int) onPageChanged;

  const AppPagination({super.key, required this.currentPage, required this.onPageChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _pageBtn("Previous", false, () => onPageChanged(currentPage - 1)),
        const SizedBox(width: 10),
        _pageBtn("$currentPage", true, () {}),
        const SizedBox(width: 10),
        _pageBtn("Next", false, () => onPageChanged(currentPage + 1)),
      ],
    );
  }

  Widget _pageBtn(String label, bool active, VoidCallback tap) {
    return GestureDetector(
      onTap: tap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: active ? const Color(0xFF3B82F6) : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(label, style: TextStyle(color: active ? Colors.white : Colors.blueGrey, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
 */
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

/*
reusableText(
              'Overview of volunteer activities',
              color: AppColors.primaryThirdElementText,
              fontSize: 14,
              fontWeight: FontWeight.normal,
            ),
            SizedBox(height: 24.h),
            GridView(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                childAspectRatio: 1.25,
              ),

              children: [
                DashBoardStatisticCard(
                  title: 'VOLUNTEERS',
                  count: '3',
                  description: 'Active in the system',
                  icon: Icon(Icons.group, color: Colors.blue),
                  bgIconColor: Color(0xFFEFF6FF),
                ),
                DashBoardStatisticCard(
                  title: 'PLACES',
                  count: '5',
                  description: 'Registered locations',
                  icon: Icon(Icons.place, color: AppColors.primaryElement),
                  bgIconColor: Color(0xFFECFDF5),
                ),
                DashBoardStatisticCard(
                  title: 'TASKS',
                  count: '6',
                  description: 'Across all places',
                  icon: Icon(
                    Icons.assignment,
                    color: AppColors.primarySecondaryButtonBg,
                  ),
                  bgIconColor: Color(0xFFFFFBEB),
                ),
                DashBoardStatisticCard(
                  title: 'ASSIGNED',
                  count: '4',
                  description: 'Currently assigned',
                  icon: Icon(
                    Icons.person_search_rounded,
                    color: Color(0xFFF43F5E),
                  ),
                  bgIconColor: Color(0xFFFFF1F2),
                ),
              ],
            ),
            VolunteersChartCard(),
            SizedBox(height: 24.h),
            TaskDistributionChartCard(),
            SizedBox(height: 24.h),
            DashboardVolunteersList(),
          ],
 */
