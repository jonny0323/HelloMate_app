import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/auth_store.dart';
import '../../../widgets/common_widgets.dart';

class EmailVerificationCompleteScreen extends StatelessWidget {
  final AuthAccount account;
  const EmailVerificationCompleteScreen({super.key, required this.account});

  @override
  Widget build(BuildContext context) {
    account.verification = VerificationStatus.verified;
    return Scaffold(
      appBar: const BackTitleBar(title: '이메일 인증'),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 88,
                height: 88,
                decoration: const BoxDecoration(color: AppColors.mintBgStrong, shape: BoxShape.circle),
                child: const Icon(Icons.check_rounded, size: 48, color: AppColors.primaryDark),
              ),
              const SizedBox(height: 24),
              const Text('이메일 인증이 완료되었어요', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              const Text(
                '이제 HelloMate의 모든 서비스를\n자유롭게 이용하실 수 있습니다.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13.5, color: AppColors.textSecondary, height: 1.5),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                child: const Text('로그인'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
