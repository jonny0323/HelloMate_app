import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/auth_store.dart';
import '../../../widgets/common_widgets.dart';
import 'find_password_code_screen.dart';

class FindPasswordEmailScreen extends StatefulWidget {
  const FindPasswordEmailScreen({super.key});

  @override
  State<FindPasswordEmailScreen> createState() => _FindPasswordEmailScreenState();
}

class _FindPasswordEmailScreenState extends State<FindPasswordEmailScreen> {
  final _emailController = TextEditingController();

  bool get _isValidEmail => RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$').hasMatch(_emailController.text.trim());

  void _submit() {
    final email = _emailController.text.trim();
    final account = AuthStore.accounts.where((a) => a.email == email).firstOrNull;
    if (account == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('등록된 이메일을 찾을 수 없어요')),
      );
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => FindPasswordCodeScreen(account: account)),
    );
  }

  @override
  void initState() {
    super.initState();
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
      appBar: const BackTitleBar(title: '비밀번호 찾기'),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('비밀번호를 잊으셨나요?', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 10),
                    const Text(
                      '가입 시 등록한 이메일 주소를 입력해 주세요.\n비밀번호 재설정을 위한 인증 번호를 보내드립니다.',
                      style: TextStyle(fontSize: 13.5, color: AppColors.textSecondary, height: 1.5),
                    ),
                    const SizedBox(height: 28),
                    const Text('이메일', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        hintText: 'example@inu.ac.kr',
                        prefixIcon: Icon(Icons.mail_outline_rounded, color: AppColors.textTertiary),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              child: ElevatedButton(
                onPressed: _isValidEmail ? _submit : null,
                child: const Text('인증 번호 전송하기'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

extension _FirstOrNull<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
