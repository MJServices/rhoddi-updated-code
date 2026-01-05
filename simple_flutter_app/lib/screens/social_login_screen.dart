import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../utils/colors.dart';
import 'welcome_back_login_screen.dart';
import 'email_signup_screen.dart';

class SocialLoginScreen extends StatelessWidget {
  const SocialLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Main content card with light cyan background
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0F2F1), // More accurate light mint/cyan color
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.all(32.0),
                  child: Column(
                    children: [
                      // Top section with logo and brand name
                      Expanded(
                        flex: 3,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Logo container - circular with cyan border
                            Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white,
                                border: Border.all(
                                  color: AppColors.primaryCyan,
                                  width: 3,
                                ),
                              ),
                              child: Center(
                                child: SvgPicture.asset(
                                  'assets/images/logo.svg',
                                  width: 40,
                                  height: 40,
                                  colorFilter: const ColorFilter.mode(
                                    AppColors.primaryCyan,
                                    BlendMode.srcIn,
                                  ),
                                  // Fallback if SVG fails to load
                                  placeholderBuilder: (context) => const Icon(
                                    Icons.location_on,
                                    color: AppColors.primaryCyan,
                                    size: 32,
                                  ),
                                ),
                              ),
                            ),
                            
                            const SizedBox(height: 20),
                            
                            // RHODDI brand name
                            const Text(
                              'RHODDI',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w300,
                                letterSpacing: 3.0,
                                color: AppColors.primaryCyan,
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Middle section with title and description
                      Expanded(
                        flex: 2,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Main title - note: screenshot shows "RHODDE" not "RHODDI"
                            const Text(
                              'Explore the RHODDE',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1F2937),
                                letterSpacing: -0.3,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            
                            const SizedBox(height: 12),
                            
                            // Subtitle/description
                            const Text(
                              'Vehicle Management System And Handle\nThe All Remote Access In The Mobile',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF6B7280),
                                height: 1.4,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      
                      // Social login buttons section
                      Expanded(
                        flex: 3,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // Continue with Google
                            _buildSocialButton(
                              iconWidget: _buildGoogleIcon(),
                              text: 'Continue with Google',
                              onPressed: () {
                                // Handle Google login
                              },
                            ),
                            
                            const SizedBox(height: 12),
                            
                            // Continue with Apple
                            _buildSocialButton(
                              iconWidget: const Icon(
                                Icons.apple,
                                size: 20,
                                color: Color(0xFF1F2937),
                              ),
                              text: 'Continue with Apple',
                              onPressed: () {
                                // Handle Apple login
                              },
                            ),
                            
                            const SizedBox(height: 12),
                            
                            // Continue with Email
                            _buildSocialButton(
                              iconWidget: _buildEmailIcon(),
                              text: 'Continue with Email',
                              onPressed: () {
                                // Navigate to Email Signup screen
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const EmailSignupScreen(),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Already have account text
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const WelcomeBackLoginScreen(),
                    ),
                  );
                },
                child: RichText(
                  text: const TextSpan(
                    text: 'Already have an account? ',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF6B7280),
                    ),
                    children: [
                      TextSpan(
                        text: 'Log in',
                        style: TextStyle(
                          fontSize: 16,
                          color: Color(0xFF2563EB),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 40),
              
              // Bottom indicator (small black line)
              Container(
                width: 134,
                height: 5,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(2.5),
                ),
              ),
              
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton({
    required Widget iconWidget,
    required String text,
    required VoidCallback onPressed,
  }) {
    return Container(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF1F2937),
          elevation: 0,
          shadowColor: Colors.transparent,
          side: const BorderSide(
            color: Color(0xFFE5E7EB),
            width: 1,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            iconWidget,
            const SizedBox(width: 12),
            Text(
              text,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Color(0xFF1F2937),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Custom Google icon that looks more professional
  Widget _buildGoogleIcon() {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300, width: 0.5),
      ),
      child: Stack(
        children: [
          // Colorful Google "G" background
          Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: SweepGradient(
                colors: [
                  Color(0xFF4285F4), // Google Blue
                  Color(0xFFEA4335), // Google Red  
                  Color(0xFFFBBC05), // Google Yellow
                  Color(0xFF34A853), // Google Green
                  Color(0xFF4285F4), // Back to blue
                ],
                stops: [0.0, 0.25, 0.5, 0.75, 1.0],
              ),
            ),
          ),
          // White center with "G"
          Center(
            child: Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: Center(
                child: Text(
                  'G',
                  style: TextStyle(
                    color: Color(0xFF4285F4),
                    fontSize: 8,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Custom Email icon that looks more professional
  Widget _buildEmailIcon() {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF4B5563),
            Color(0xFF374151),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Email envelope shape
          Center(
            child: Container(
              width: 12,
              height: 9,
              decoration: BoxDecoration(
                color: Colors.transparent,
                border: Border.all(color: Colors.white, width: 1),
                borderRadius: BorderRadius.circular(1),
              ),
            ),
          ),
          // Email flap
          Center(
            child: CustomPaint(
              size: Size(12, 9),
              painter: EmailFlapPainter(),
            ),
          ),
        ],
      ),
    );
  }
}

// Custom painter for email flap
class EmailFlapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    
    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width / 2, size.height * 0.6);
    path.lineTo(size.width, 0);
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// Custom painter for Google logo (keeping as backup)
class GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    
    // Simple Google-inspired circle with gradient
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final gradient = RadialGradient(
      colors: [
        Color(0xFF4285F4),
        Color(0xFFEA4335),
      ],
    );
    
    paint.shader = gradient.createShader(rect);
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      size.width / 2,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}