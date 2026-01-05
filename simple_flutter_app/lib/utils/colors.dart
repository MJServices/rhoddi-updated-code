import 'package:flutter/material.dart';

class AppColors {
  // RHODDI Brand Colors - matching the screenshot exactly
  static const Color primaryCyan = Color(0xFF00D4D4); // Main cyan/turquoise
  static const Color lightCyan = Color(0xFF4DFFFF);   // Lighter cyan
  static const Color darkCyan = Color(0xFF00A8A8);    // Darker cyan
  static const Color primaryBlue = Color(0xFF1E40AF);  // Button blue
  static const Color primaryWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF1F2937);
  static const Color textLight = Color(0xFF6B7280);
  static const Color buttonBlue = Color(0xFF2563EB);   // Continue button blue
  static const Color backgroundColor = Color(0xFFF0FDFF); // Very light cyan background
  
  // Splash screen specific colors matching screenshot
  static const Color splashBackground = Color(0xFFE0FFFE); // Light cyan background
  static const Color logoColor = Color(0xFF00D4D4);        // RHODDI logo color
  
  // Gradient colors matching the screenshot
  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFFE0FFFE), // Very light cyan at top
      Color(0xFFF0FDFF), // Slightly different cyan
      Color(0xFFFFFFFF), // White at bottom
    ],
    stops: [0.0, 0.3, 1.0],
  );
  
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF00D4D4),
      Color(0xFF4DFFFF),
      Color(0xFF00A8A8),
    ],
    stops: [0.0, 0.5, 1.0],
  );
}
