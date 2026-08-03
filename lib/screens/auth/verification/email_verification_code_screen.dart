import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/auth_store.dart';
import '../../../widgets/common_widgets.dart';
import '../../../widgets/auth_widgets.dart';
import 'email_verification_complete_screen.dart';

const _mockCode = '123456';

class EmailVerificationCodeScreen extends StatefulWidget {
  final AuthAccount account;
  final String email;
  const EmailVerificationCodeScreen({super.key, required this.account, required this.email});

  @override
  State<EmailVerificationCodeScreen> createState() => _EmailVerificationCodeScreenState();
}

class _EmailVerificationCodeScreenState extends State<EmailVerificationCodeScreen> {
  final _otpKey = GlobalKey<OtpCodeInputState>();
  String _code = '';
  bool _hasError = false;
  int _resendToken = 0;

  void _resend() {
    setState(() {
      _resendToken++;
      _hasError = false;
    });
    _otpKey.currentState?.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('인증 번호를 다시 보냈어요')),
    );
  }

  void _submit() {
    if (_code == _mockCode) {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => EmailVerificationCompleteScreen(account: widget.account)),
      );
    } else {
      setState(() => _hasError = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackTitleBar(title: '이메일 인증'),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('인증 번호 입력', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 10),
                    const Text('이메일로 발송된 6자리 인증 번호를 입력해 주세요.',
                        style: TextStyle(fontSize: 13.5, color: AppColors.textSecondary)),
                    const SizedBox(height: 28),
                    OtpCodeInput(
                      key: _otpKey,
                      hasError: _hasError,
                      onChanged: (v) => setState(() {
                        _code = v;
                        _hasError = false;
                      }),
                    ),
                    if (_hasError) ...[
                      const SizedBox(height: 10),
                      const Text('인증번호가 일치하지 않아요',
                          style: TextStyle(fontSize: 12.5, color: Colors.red, fontWeight: FontWeight.w600)),
                    ],
                    const SizedBox(height: 16),
                    Center(
                      child: Column(
                        children: [
                          OtpTimer(key: ValueKey(_resendToken), onExpire: () {}),
                          const SizedBox(height: 10),
                          TextButton(
                            onPressed: _resend,
                            child: const Text('인증 번호 재발송',
                                style: TextStyle(fontSize: 13, color: AppColors.textSecondary, decoration: TextDecoration.underline)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              child: ElevatedButton.icon(
                onPressed: _code.length == 6 ? _submit : null,
                icon: const Text('다음', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                label: const Icon(Icons.arrow_forward_rounded, size: 18, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
