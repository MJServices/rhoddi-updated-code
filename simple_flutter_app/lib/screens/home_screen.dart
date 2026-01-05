import 'package:flutter/material.dart';
import '../utils/colors.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';
import 'splash_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('RHODDI'),
        backgroundColor: AppColors.primaryCyan,
        foregroundColor: AppColors.primaryWhite,
        elevation: 0,
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.spacingL),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Success icon with RHODDI branding
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: AppColors.primaryCyan.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppConstants.radiusXXL),
                  border: Border.all(
                    color: AppColors.primaryCyan,
                    width: 2,
                  ),
                ),
                child: const Icon(
                  Icons.check_circle_outline,
                  size: 60,
                  color: AppColors.primaryCyan,
                ),
              ),
              
              const SizedBox(height: AppConstants.spacingXXL),
              
              // Welcome message
              Text(
                'Welcome to RHODDI!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primaryCyan,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: AppConstants.spacingM),
              
              // Description
              Text(
                'You have successfully navigated from the splash screen.\nThe Continue button worked perfectly!',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.textLight,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: AppConstants.spacingXXL * 2),
              
              // Back to splash button
              CustomButton(
                text: 'Back to Splash',
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    PageRouteBuilder(
                      pageBuilder: (context, animation, secondaryAnimation) => const SplashScreen(),
                      transitionsBuilder: (context, animation, secondaryAnimation, child) {
                        const begin = Offset(-1.0, 0.0);
                        const end = Offset.zero;
                        const curve = Curves.easeInOut;
                        
                        var tween = Tween(begin: begin, end: end).chain(
                          CurveTween(curve: curve),
                        );
                        
                        return SlideTransition(
                          position: animation.drive(tween),
                          child: child,
                        );
                      },
                      transitionDuration: AppConstants.animationDurationMedium,
                    ),
                  );
                },
                width: double.infinity,
                backgroundColor: AppColors.primaryCyan,
              ),
              
              const SizedBox(height: AppConstants.spacingM),
              
              // Info text
              Text(
                'This demonstrates the navigation functionality\nof the RHODDI splash screen implementation.',
                style: TextStyle(
                  fontSize: 14,
                  color: AppColors.textLight.withOpacity(0.7),
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}