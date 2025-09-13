import 'package:flutter/material.dart';
import 'package:mixer/features/applied_blind_mixer/view/applied_blind_mixer.dart';
import 'package:mixer/features/blind_mixer/view/blind_mixer.dart';
import 'package:mixer/features/edit_profile/view/edit_profile.dart';
import 'package:mixer/features/home/view/filter_home_screen.dart';
import 'package:mixer/features/home/view/home_screen.dart';
import 'package:mixer/features/mixer_plan/view/mixer_plan_screen.dart';
import 'package:mixer/features/mixer_vip_plan/view/mixer_vip_plan_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        fontFamily: "Manrope",
      ),
      home: EditProfileScreen(),
    );
  }
}
