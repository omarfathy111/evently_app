import 'package:evently_app/core/utils/app_assets.dart';
import 'package:evently_app/core/utils/app_routes.dart';
import 'package:evently_app/core/utils/app_size_utils.dart';
import 'package:evently_app/core/utils/app_styles.dart';
import 'package:evently_app/screens/widgets/text_widget.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, AppRoutes.introductionScreen);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: Image.asset(AppAssets.eventlyLogoLight, fit: BoxFit.cover),
          ),
          Padding(
            padding: EdgeInsets.only(
              bottom: AppSizeUtils.getheight(context) * 0.10,
            ),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Image.asset(AppAssets.logo, fit: BoxFit.cover),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              bottom: AppSizeUtils.getheight(context) * 0.07,
            ),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: TextWidget(
                textName: 'Supervised by Mohamed Nabil',
                style: AppStyles.medium14Black,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
