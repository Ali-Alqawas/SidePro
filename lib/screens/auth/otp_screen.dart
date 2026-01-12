import 'package:flutter/material.dart';
import '../../core/constants/side_colors.dart';
import '../../widgets/widgets.dart';
import '../auth/interests_screen.dart';

/// SIDE OTP Verification Screen
class OTPScreen extends StatefulWidget {
  final String email;

  const OTPScreen({super.key, required this.email});

  @override
  State<OTPScreen> createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  final List<TextEditingController> _controllers =
      List.generate(4, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(4, (_) => FocusNode());
  bool _isLoading = false;
  int _resendTimer = 60;
  bool _canResend = false;

  @override
  void initState() {
    super.initState();
    _startResendTimer();
  }

  void _startResendTimer() {
    Future.doWhile(() async {
      await Future.delayed(const Duration(seconds: 1));
      if (mounted && _resendTimer > 0) {
        setState(() {
          _resendTimer--;
        });
        return true;
      } else if (mounted) {
        setState(() {
          _canResend = true;
        });
        return false;
      }
      return false;
    });
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    for (var node in _focusNodes) {
      node.dispose();
    }
    super.dispose();
  }

  void _handleVerify() async {
    final otp = _controllers.map((c) => c.text).join();
    if (otp.length != 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('الرجاء إدخال رمز التحقق كاملاً'),
          backgroundColor: SideColors.error,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate verification delay
    await Future.delayed(const Duration(seconds: 1));

    if (mounted) {
      setState(() {
        _isLoading = false;
      });

      // Navigate to interests selection
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const InterestsScreen()),
      );
    }
  }

  void _handleResend() {
    if (_canResend) {
      setState(() {
        _resendTimer = 60;
        _canResend = false;
      });
      _startResendTimer();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم إرسال رمز التحقق مرة أخرى'),
          backgroundColor: SideColors.success,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: SideColors.primary,
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            height: MediaQuery.of(context).size.height -
                MediaQuery.of(context).padding.top -
                MediaQuery.of(context).padding.bottom,
            child: Column(
              children: [
                // Header with Logo
                const SideHeader(),

                const SizedBox(height: 20),

                // OTP Card
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: SideCard(
                      showArc: true,
                      headerWidget: Container(
                        margin: const EdgeInsets.only(top: 60),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: SideColors.secondary.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.verified_user_outlined,
                          size: 40,
                          color: SideColors.secondary,
                        ),
                      ),
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 8),
                          // Title
                          const Text(
                            'التحقق',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: SideColors.primary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          // Description
                          const Text(
                            'أدخل رمز التحقق المرسل إلى بريدك',
                            style: TextStyle(
                              fontFamily: 'Cairo',
                              fontSize: 14,
                              color: SideColors.accent,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 32),

                          // OTP Input
                          SideOTPInput(
                            controllers: _controllers,
                            focusNodes: _focusNodes,
                            onCompleted: (otp) {
                              _handleVerify();
                            },
                          ),
                          const SizedBox(height: 32),

                          // Verify Button
                          SideButton(
                            text: 'تحقق',
                            onPressed: _handleVerify,
                            isLoading: _isLoading,
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ),

                // Resend Code
                Padding(
                  padding: const EdgeInsets.only(bottom: 32),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (_canResend)
                        SideTextButton(
                          text: 'إعادة الإرسال',
                          onPressed: _handleResend,
                        )
                      else
                        Text(
                          '$_resendTimer ثانية',
                          style: const TextStyle(
                            fontFamily: 'Cairo',
                            color: SideColors.secondary,
                            fontSize: 14,
                          ),
                        ),
                      const SizedBox(width: 8),
                      const Text(
                        'لم تستلم الرمز؟',
                        style: TextStyle(
                          fontFamily: 'Cairo',
                          color: SideColors.cream,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
