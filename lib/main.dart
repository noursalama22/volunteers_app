import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:volnuteer/screens/application/application_screen.dart';

void main() {
  runApp(const MyApp());
}

//TODO: aPP LOGO
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Volunteer App',
          theme: ThemeData(
            appBarTheme: AppBarTheme(elevation: 1),
            canvasColor: Colors.white,
            // colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          home: const ApplicationScreen(),
        );
      },
    );
  }
}
