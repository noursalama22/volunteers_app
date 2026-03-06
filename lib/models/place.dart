import 'package:flutter/material.dart';

import '../common/values/colors.dart';

class Place {
  final String title;
  final String address;
  // final String type; //TODO:add type
  final Icon icon;
  final Color iconBg;

  Place({
    required this.title,
    this.iconBg = const Color(0xFFE8F0FE),
    required this.address,
    this.icon = const Icon(Icons.school),
  });
}

List<Place> places = [
  Place(
    title: 'Hope Vocational Training Center',
    address: 'Omar Al-Mukhtar Street, Gaza City',
    icon: Icon(Icons.business, color: Color(0xFF3B7DDD)),
  ),
  Place(
    title: 'Al-Shifa Medical Clinic',
    address: 'Khan Younis – Al-Amal District',
    icon: Icon(Icons.local_hospital, color: AppColors.primaryGreenText),
    iconBg: AppColors.primaryGreenBg,
  ),
  Place(
    title: 'Smile of Hope Charity Association',
    address: 'Rafah – Al-Bahr Street',
    icon: Icon(Icons.volunteer_activism, color: Color(0xFF4F46E5)),
  ),
  Place(
    title: 'Al-Noor Primary Mixed School',
    address: 'Al-Zaytoun District, Gaza',
    icon: Icon(Icons.school, color: Color(0xFF9333EA)),
    iconBg: Color(0xFFF3E8FF),
  ),
  Place(title: '', address: '', icon: Icon(Icons.business)),
  Place(title: '', address: '', icon: Icon(Icons.business)),
  Place(title: '', address: '', icon: Icon(Icons.business)),
];
