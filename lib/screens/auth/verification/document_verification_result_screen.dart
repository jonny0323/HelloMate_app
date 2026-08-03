import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/auth_store.dart';
import '../../../widgets/common_widgets.dart';

class DocumentVerificationResultScreen extends StatelessWidget {
  final AuthAccount account;
  final bool success;
  const DocumentVerificationResultScreen({super.key, required this.account, required this.success});

  @override
  Widget build(BuildContext context) {
    if (success) account.verification = VerificationStatus.verified;
    return Scaffold(
      appBar: const BackTitleBar(title: '서류 인증'),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 88,
                height: 88,
                decoration: BoxDecoration(
                  color: success ? AppColors.mintBgStrong : const Color(0xFFFCE4E1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  success ? Icons.check_rounded : Icons.priority_high_rounded,
                  size: 48,
                  color: success ? AppColors.primaryDark : const Color(0xFFE0523F),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                success ? '서류 인증이 완료되었어요' : '서류를 다시 확인해 주세요',
                style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 10),
              Text(
                success
                    ? '이제 HelloMate의 모든 서비스를\n자유롭게 이용하실 수 있습니다.'
                    : '제출하신 학생 인증 서류에서 보완이 필요한\n항목이 발견되었습니다.',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 13.5, color: AppColors.textSecondary, height: 1.5),
              ),
              const Spacer(),
              if (success)
                ElevatedButton(
                  onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                  child: const Text('로그인'),
                )
              else
                ElevatedButton.icon(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.upload_file_rounded, size: 18, color: Colors.white),
                  label: const Text('다시 제출하기'),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
