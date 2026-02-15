import 'dart:async';
import 'package:flutter/material.dart';
import '../../widgets/otp_input_field.dart';

/// OTP Verification Screen
class OtpScreen extends StatefulWidget {
  final String phoneNumber;

  const OtpScreen({
    super.key,
    required this.phoneNumber,
  });

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  static const int _otpLength = 6;
  static const int _resendTime = 30;
  
  final List<FocusNode> _focusNodes = List.generate(
    _otpLength,
    (_) => FocusNode(),
  );
  
  final List<String> _otpValues = List.generate(_otpLength, (_) => '');
  
  int _remainingSeconds = _resendTime;
  Timer? _timer;
  bool _canResend = false;
  bool _isVerifying = false;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        setState(() {
          _canResend = true;
        });
        _timer?.cancel();
      }
    });
  }

  void _resendCode() {
    if (_canResend) {
      setState(() {
        _remainingSeconds = _resendTime;
        _canResend = false;
        _otpValues.fillRange(0, _otpLength, '');
      });
      
      // Clear all fields
      for (var i = 0; i < _focusNodes.length; i++) {
        _focusNodes[i].unfocus();
      }
      _focusNodes.first.requestFocus();
      
      _startTimer();
      
      // Show confirmation snackbar
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Verification code resent'),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          margin: EdgeInsets.all(MediaQuery.of(context).size.width * 0.05),
        ),
      );
    }
  }

  Future<void> _verifyOtp() async {
    final otp = _otpValues.join();
    
    if (otp.length != _otpLength) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please enter complete OTP'),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          margin: EdgeInsets.all(MediaQuery.of(context).size.width * 0.05),
        ),
      );
      return;
    }

    setState(() {
      _isVerifying = true;
    });

    // Simulate OTP verification
    await Future.delayed(const Duration(seconds: 1));

    if (!mounted) return;

    setState(() {
      _isVerifying = false;
    });

    // Navigate to HomeScreen (replace with your actual HomeScreen)
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  void dispose() {
    _timer?.cancel();
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: isDark ? Colors.white : Colors.black,
          ),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: size.width * 0.06,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: size.height * 0.02),

              // Title
              Text(
                'Verify Phone',
                style: theme.textTheme.displayMedium?.copyWith(
                  fontSize: size.width * 0.08,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Colors.black,
                ),
              ),
              
              SizedBox(height: size.height * 0.01),
              
              // Subtitle with phone number
              RichText(
                text: TextSpan(
                  text: 'Enter the code sent to ',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontSize: size.width * 0.04,
                    color: isDark 
                        ? Colors.white.withOpacity(0.7)
                        : Colors.black.withOpacity(0.6),
                  ),
                  children: [
                    TextSpan(
                      text: widget.phoneNumber,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontSize: size.width * 0.04,
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.primary,
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: size.height * 0.06),

              // OTP Input Fields
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(_otpLength, (index) {
                  return OtpInputField(
                    focusNode: _focusNodes[index],
                    nextFocusNode: index < _otpLength - 1 
                        ? _focusNodes[index + 1] 
                        : null,
                    isLast: index == _otpLength - 1,
                    onCompleted: (value) {
                      setState(() {
                        _otpValues[index] = value;
                      });
                    },
                  );
                }),
              ),

              SizedBox(height: size.height * 0.04),

              // Timer and Resend
              Center(
                child: Column(
                  children: [
                    if (!_canResend)
                      Text(
                        'Resend code in $_remainingSeconds seconds',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontSize: size.width * 0.035,
                          color: isDark 
                              ? Colors.white.withOpacity(0.5)
                              : Colors.black.withOpacity(0.5),
                        ),
                      )
                    else
                      GestureDetector(
                        onTap: _resendCode,
                        child: Text(
                          'Resend Code',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontSize: size.width * 0.035,
                            fontWeight: FontWeight.bold,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              const Spacer(),

              // Verify Button
              SizedBox(
                width: double.infinity,
                height: size.height * 0.06,
                child: ElevatedButton(
                  onPressed: _isVerifying ? null : _verifyOtp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.primary,
                    foregroundColor: Colors.black,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(
                        size.width * 0.03,
                      ),
                    ),
                  ),
                  child: _isVerifying
                      ? SizedBox(
                          width: size.width * 0.06,
                          height: size.width * 0.06,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.black,
                            ),
                          ),
                        )
                      : Text(
                          'Verify',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontSize: size.width * 0.04,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),
                ),
              ),

              SizedBox(height: size.height * 0.03),
            ],
          ),
        ),
      ),
    );
  }
}