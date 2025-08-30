import 'package:flutter/material.dart';
import 'package:ivy/cors/services/token_storage.dart';
import 'package:ivy/cors/routes/routes_name.dart';
import 'package:ivy/cors/themes/app_colors.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final TokenStorage tokenStorage = TokenStorage();

  @override
  void initState() {
    super.initState();
    _navigateAfterSplash();
  }

  Future<void> _navigateAfterSplash() async {

    await Future.delayed(
      const Duration(seconds: 2),
    ); // Show splash for 2 seconds

    final token = await tokenStorage.getToken();

    if (context.mounted) {
      if (token != null && token.isNotEmpty) {
        Navigator.pushReplacementNamed(context, RouteName.parentScreen);
      } else {
        Navigator.pushReplacementNamed(context, RouteName.loginScreen);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Image.asset('assets/images/ivy_logo_green.png', scale: 2),
      ),
    );
  }
}
