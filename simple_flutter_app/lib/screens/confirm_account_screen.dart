import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'otp_error_screen.dart';
import 'finish_signup_screen.dart';

class ConfirmAccountScreen extends StatefulWidget {
  final String phoneNumber;
  final String countryCode;
  final String otpMethod;
  
  const ConfirmAccountScreen({
    super.key,
    required this.phoneNumber,
    required this.countryCode,
    required this.otpMethod,
  });

  @override
  State<ConfirmAccountScreen> createState() => _ConfirmAccountScreenState();
}

class _ConfirmAccountScreenState extends State<ConfirmAccountScreen> {
  final List<TextEditingController> _controllers = List.generate(6, (index) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (index) => FocusNode());
  String _currentPhoneDisplay = '';
  
  @override
  void initState() {
    super.initState();
    // Initialize with the passed phone number
    _currentPhoneDisplay = '${widget.countryCode}${widget.phoneNumber}';
    
    // Add listeners to all controllers to update phone display
    for (int i = 0; i < _controllers.length; i++) {
      _controllers[i].addListener(() {
        _updatePhoneDisplay();
      });
    }
  }
  
  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var focusNode in _focusNodes) {
      focusNode.dispose();
    }
    super.dispose();
  }
  
  void _updatePhoneDisplay() {
    setState(() {
      // Get current OTP input
      String currentOtp = _controllers.map((controller) => controller.text).join();
      
      // Update display to show the phone number with current input
      if (currentOtp.isNotEmpty) {
        _currentPhoneDisplay = '${widget.countryCode}${widget.phoneNumber}$currentOtp';
      } else {
        _currentPhoneDisplay = '${widget.countryCode}${widget.phoneNumber}';
      }
    });
  }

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
          'Confirm account',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Color(0xFF1F2937),
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 32),
                    
                    // Title
                    const Text(
                      'Enter your verification code',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    
                    const SizedBox(height: 8),
                    
                    // Subtitle with dynamic phone number display
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'We sent it to',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          _currentPhoneDisplay,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                          ),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 40),
                    
                    // OTP Input Fields
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: List.generate(6, (index) {
                        return Container(
                          width: 48,
                          height: 56,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: const Color(0xFFE5E7EB),
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: TextField(
                            controller: _controllers[index],
                            focusNode: _focusNodes[index],
                            textAlign: TextAlign.center,
                            readOnly: true, // Disable system keyboard
                            showCursor: false, // Hide cursor
                            enableInteractiveSelection: false, // Disable text selection
                            maxLength: 1,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF1F2937),
                            ),
                            decoration: const InputDecoration(
                              counterText: '',
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        );
                      }),
                    ),
                    
                    const SizedBox(height: 32),
                    
                    // Resend options
                    Row(
                      children: [
                        const Text(
                          'Don\'t get an email?',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6B7280),
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () {
                            // Handle resend
                            _showResendSnackBar();
                          },
                          child: const Text(
                            'Send again',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF2563EB),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 40),
                    
                    // Confirm button
                    Container(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {
                          _handleConfirm();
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
                          'Confirm',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Custom Numeric Keypad
            Container(
              color: const Color(0xFFF9FAFB),
              child: Column(
                children: [
                  // First row: 1, 2, 3
                  Row(
                    children: [
                      _buildKeypadButton('1', ''),
                      _buildKeypadButton('2', 'ABC'),
                      _buildKeypadButton('3', 'DEF'),
                    ],
                  ),
                  // Second row: 4, 5, 6
                  Row(
                    children: [
                      _buildKeypadButton('4', 'GHI'),
                      _buildKeypadButton('5', 'JKL'),
                      _buildKeypadButton('6', 'MNO'),
                    ],
                  ),
                  // Third row: 7, 8, 9
                  Row(
                    children: [
                      _buildKeypadButton('7', 'PQRS'),
                      _buildKeypadButton('8', 'TUV'),
                      _buildKeypadButton('9', 'WXYZ'),
                    ],
                  ),
                  // Fourth row: *, 0, backspace
                  Row(
                    children: [
                      _buildKeypadButton('', '', isSpecial: true), // Empty space
                      _buildKeypadButton('0', ''),
                      _buildKeypadButton('⌫', '', isBackspace: true),
                    ],
                  ),
                  
                  // Bottom indicator (small black line)
                  Container(
                    width: 134,
                    height: 5,
                    margin: const EdgeInsets.only(top: 20, bottom: 20),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(2.5),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKeypadButton(String number, String letters, {bool isBackspace = false, bool isSpecial = false}) {
    if (isSpecial) {
      return Expanded(
        child: Container(
          height: 60,
          child: const SizedBox(),
        ),
      );
    }
    
    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (isBackspace) {
            _handleBackspace();
          } else {
            _handleKeypadInput(number);
          }
        },
        child: Container(
          height: 60,
          decoration: BoxDecoration(
            color: const Color(0xFFF9FAFB),
            border: Border.all(
              color: const Color(0xFFE5E7EB),
              width: 0.5,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (isBackspace)
                const Icon(
                  Icons.backspace_outlined,
                  color: Color(0xFF1F2937),
                  size: 24,
                )
              else ...[
                Text(
                  number,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF1F2937),
                  ),
                ),
                if (letters.isNotEmpty)
                  Text(
                    letters,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF6B7280),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  void _handleKeypadInput(String digit) {
    // Find the first empty field
    for (int i = 0; i < _controllers.length; i++) {
      if (_controllers[i].text.isEmpty) {
        setState(() {
          _controllers[i].text = digit;
        });
        break;
      }
    }
  }

  void _handleBackspace() {
    setState(() {
      // Clear the last filled field
      for (int i = _controllers.length - 1; i >= 0; i--) {
        if (_controllers[i].text.isNotEmpty) {
          _controllers[i].clear();
          break;
        }
      }
    });
  }

  void _handleConfirm() {
    String otp = _controllers.map((controller) => controller.text).join();
    
    if (otp.length == 6) {
      // Navigate to Finish Sign Up screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => FinishSignupScreen(
            phoneNumber: widget.phoneNumber,
            countryCode: widget.countryCode,
          ),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter the complete 6-digit code'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _showLoadingAndNavigateToError() {
    // Show loading state briefly, then navigate to error screen
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => const Center(
        child: CircularProgressIndicator(
          color: Color(0xFF2563EB),
        ),
      ),
    );
    
    // Simulate verification delay
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pop(context); // Close loading dialog
      
      // Navigate to error screen
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => OtpErrorScreen(
            phoneNumber: widget.phoneNumber,
            countryCode: widget.countryCode,
            otpMethod: widget.otpMethod,
          ),
        ),
      );
    });
  }

  void _showResendSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Verification code sent again via ${widget.otpMethod == 'sms' ? 'SMS' : 'Phone call'}',
        ),
        backgroundColor: const Color(0xFF00E5FF),
      ),
    );
  }
}