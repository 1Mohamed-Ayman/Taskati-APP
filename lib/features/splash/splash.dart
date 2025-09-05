import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:lottie/lottie.dart';
import 'package:taskati/core/constants/app_images.dart';
import 'package:taskati/core/constants/functions/navigation.dart';
import 'package:taskati/core/utils/text_styles.dart';
import 'package:taskati/features/addTasks/addTasks.dart';
import 'package:taskati/features/upload/upload_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3), () {
      pushWithReplacement(context, const Addtasks());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset(AppImages.logojson, width: 250),
            Gap(15),
            Text(
              'Taskati',
              style: TextStyles.titleStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
            ),
            Gap(15),
            Text(
              'It\'s time to get organized',
              style: TextStyles.smallStyle(fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
