import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/auth_store.dart';
import '../../../widgets/common_widgets.dart';
import 'email_verification_code_screen.dart';

class EmailVerificationScreen extends StatefulWidget {
  final AuthAccount account;
  const EmailVerificationScreen({super.key, required this.account});

  @override
  State<EmailVerificationScreen> createState() => _EmailVerificationScreenState();
}

class _EmailVerificationScreenState extends State<EmailVerificationScreen> {
  final _emailController = TextEditingController();

  bool get _isValidSchoolEmail =>
      RegExp(r'^[\w.+-]+@[\w-]+\.(ac\.kr|edu)$').hasMatch(_emailController.text.trim());

  void _submit() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => EmailVerificationCodeScreen(account: widget.account, email: _emailController.text.trim()),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _emailController.text = widget.account.email;
    _emailController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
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
                    const Text('학교 이메일을 입력해 주세요.', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 10),
                    const Text(
                      '학생 인증을 위해 학교 공식 이메일 주소가 필요합니다.\n재학 중인 대학교의 이메일을 입력해 주세요.',
                      style: TextStyle(fontSize: 13.5, color: AppColors.textSecondary, height: 1.5),
                    ),
                    const SizedBox(height: 28),
                    const Text('학교 이메일', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        hintText: 'example@inu.ac.kr',
                        prefixIcon: Icon(Icons.mail_outline_rounded, color: AppColors.textTertiary),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(color: AppColors.mintBg, borderRadius: BorderRadius.circular(14)),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('인증 유의사항', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800, color: AppColors.primaryDark)),
                          SizedBox(height: 10),
                          _Bullet('반드시 학교 도메인(@ac.kr, @edu 등)이 포함된 공식 메일을 사용해야 합니다.'),
                          SizedBox(height: 6),
                          _Bullet('메일이 도착하지 않는 경우 스팸 메일함을 확인해 주세요.'),
                          SizedBox(height: 6),
                          _Bullet('동일한 이메일로는 한 번만 가입이 가능합니다.'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              child: ElevatedButton(
                onPressed: _isValidSchoolEmail ? _submit : null,
                child: const Text('인증 번호 전송하기'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Bullet extends StatelessWidget {
  final String text;
  const _Bullet(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 5),
          child: Icon(Icons.circle, size: 4, color: AppColors.primaryDark),
        ),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary, height: 1.5))),
      ],
    );
  }
}
