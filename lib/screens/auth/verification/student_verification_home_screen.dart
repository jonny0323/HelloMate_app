import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/auth_store.dart';
import '../../../widgets/common_widgets.dart';
import 'email_verification_screen.dart';
import 'document_verification_screen.dart';

class StudentVerificationHomeScreen extends StatelessWidget {
  final AuthAccount account;
  const StudentVerificationHomeScreen({super.key, required this.account});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackTitleBar(title: '학생 인증'),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          children: [
            const Text('거의 다 왔어요!', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            const Text(
              'HelloMate의 안전한 커뮤니티 이용을 위해\n대학교 학생 인증을 완료해주세요.',
              style: TextStyle(fontSize: 13.5, color: AppColors.textSecondary, height: 1.5),
            ),
            const SizedBox(height: 24),
            _VerificationOptionCard(
              icon: Icons.mail_outline_rounded,
              title: '이메일로 인증하기',
              badge: '가장 빠름',
              description: '학교 공식 웹메일(@univ.ac.kr)로 보내드린 인증코드를 입력하세요.',
              etaLabel: '평균 소요 시간: 1분 내외',
              buttonLabel: '이메일 인증 시작',
              buttonIcon: Icons.arrow_forward_rounded,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => EmailVerificationScreen(account: account)),
              ),
            ),
            const SizedBox(height: 16),
            _VerificationOptionCard(
              icon: Icons.badge_outlined,
              title: '서류 사진으로 인증하기',
              description: '학생증, 재학증명서 등 증빙 서류를 사진으로 촬영하여 업로드하세요.',
              etaLabel: '영업일 기준 1~2일 내 승인 완료',
              buttonLabel: '서류 업로드 시작',
              buttonIcon: Icons.camera_alt_outlined,
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => DocumentVerificationScreen(account: account)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _VerificationOptionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? badge;
  final String description;
  final String etaLabel;
  final String buttonLabel;
  final IconData buttonIcon;
  final VoidCallback onTap;

  const _VerificationOptionCard({
    required this.icon,
    required this.title,
    this.badge,
    required this.description,
    required this.etaLabel,
    required this.buttonLabel,
    required this.buttonIcon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.scaffoldGrey,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(title, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800)),
              if (badge != null) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(color: AppColors.badgeGreen, borderRadius: BorderRadius.circular(20)),
                  child: Text(badge!, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.badgeGreenText)),
                ),
              ],
            ],
          ),
          const SizedBox(height: 8),
          Text(description, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.5)),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(Icons.access_time_rounded, size: 14, color: AppColors.textTertiary),
              const SizedBox(width: 4),
              Text(etaLabel, style: const TextStyle(fontSize: 12, color: AppColors.textTertiary)),
            ],
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: onTap,
            icon: Text(buttonLabel, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
            label: Icon(buttonIcon, size: 18, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
