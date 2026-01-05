import 'package:flutter/material.dart';
import 'confirm_account_screen.dart';

class OtpOptionScreen extends StatefulWidget {
  final String phoneNumber;
  final String countryCode;
  
  const OtpOptionScreen({
    super.key,
    required this.phoneNumber,
    required this.countryCode,
  });

  @override
  State<OtpOptionScreen> createState() => _OtpOptionScreenState();
}

class _OtpOptionScreenState extends State<OtpOptionScreen> {
  String _selectedOption = 'sms'; // Default to SMS option

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: Color(0xFF1F2937),
            size: 20,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Choose OTP Option',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1F2937),
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              
              // SMS/Text option
              GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedOption = 'sms';
                  });
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _selectedOption == 'sms' 
                          ? const Color(0xFF00E5FF)
                          : const Color(0xFFE5E7EB),
                      width: _selectedOption == 'sms' ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    color: _selectedOption == 'sms' 
                        ? const Color(0xFF00E5FF).withOpacity(0.05)
                        : Colors.white,
                  ),
                  child: Row(
                    children: [
                      // SMS icon
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFF00E5FF).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.sms_outlined,
                          color: Color(0xFF00E5FF),
                          size: 24,
                        ),
                      ),
                      
                      const SizedBox(width: 16),
                      
                      // Text content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Via SMS/Text',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'We will send you a verification code to ${widget.countryCode} ${widget.phoneNumber}',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF6B7280),
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Radio button
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _selectedOption == 'sms' 
                                ? const Color(0xFF00E5FF)
                                : const Color(0xFFD1D5DB),
                            width: 2,
                          ),
                          color: _selectedOption == 'sms' 
                              ? const Color(0xFF00E5FF)
                              : Colors.white,
                        ),
                        child: _selectedOption == 'sms'
                            ? const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 16,
                              )
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Phone call option
              GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedOption = 'call';
                  });
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: _selectedOption == 'call' 
                          ? const Color(0xFF00E5FF)
                          : const Color(0xFFE5E7EB),
                      width: _selectedOption == 'call' ? 2 : 1,
                    ),
                    borderRadius: BorderRadius.circular(12),
                    color: _selectedOption == 'call' 
                        ? const Color(0xFF00E5FF).withOpacity(0.05)
                        : Colors.white,
                  ),
                  child: Row(
                    children: [
                      // Phone icon
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: const Color(0xFF00E5FF).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.phone_outlined,
                          color: Color(0xFF00E5FF),
                          size: 24,
                        ),
                      ),
                      
                      const SizedBox(width: 16),
                      
                      // Text content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Phone call',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF1F2937),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'We will call you with a verification code to ${widget.countryCode} ${widget.phoneNumber}',
                              style: const TextStyle(
                                fontSize: 14,
                                color: Color(0xFF6B7280),
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                      
                      // Radio button
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: _selectedOption == 'call' 
                                ? const Color(0xFF00E5FF)
                                : const Color(0xFFD1D5DB),
                            width: 2,
                          ),
                          color: _selectedOption == 'call' 
                              ? const Color(0xFF00E5FF)
                              : Colors.white,
                        ),
                        child: _selectedOption == 'call'
                            ? const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 16,
                              )
                            : null,
                      ),
                    ],
                  ),
                ),
              ),
              
              const Spacer(),
              
              // Continue button
              Container(
                width: double.infinity,
                height: 56,
                margin: const EdgeInsets.only(bottom: 40),
                child: ElevatedButton(
                  onPressed: () {
                    // Navigate to OTP verification screen
                    _navigateToOtpVerification();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2563EB),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Continue',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              
              // Bottom indicator (small black line)
              Center(
                child: Container(
                  width: 134,
                  height: 5,
                  margin: const EdgeInsets.only(bottom: 20),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(2.5),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToOtpVerification() {
    // Navigate to Confirm Account screen
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ConfirmAccountScreen(
          phoneNumber: widget.phoneNumber,
          countryCode: widget.countryCode,
          otpMethod: _selectedOption,
        ),
      ),
    );
  }
}