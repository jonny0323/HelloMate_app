import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/auth_store.dart';
import '../../widgets/common_widgets.dart';
import '../auth/login_screen.dart';
import '../auth/verification/student_verification_home_screen.dart';
import 'edit_profile_screen.dart';
import 'reset_password/reset_password_email_screen.dart';
import 'my_posts_screen.dart';
import 'my_comments_screen.dart';

class MyPageScreen extends StatefulWidget {
  const MyPageScreen({super.key});

  @override
  State<MyPageScreen> createState() => _MyPageScreenState();
}

class _MyPageScreenState extends State<MyPageScreen> {
  AuthAccount get _account => AuthStore.currentAccount!;

  void _logout() {
    AuthStore.currentAccount = null;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final verified = _account.verification == VerificationStatus.verified;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            const HelloMateTopBar(),
            const SizedBox(height: 16),
            Row(
              children: [
                const CircleAvatar(
                  radius: 26,
                  backgroundColor: AppColors.scaffoldGrey,
                  child: Icon(Icons.person_outline_rounded, size: 28, color: AppColors.textTertiary),
                ),
                const SizedBox(width: 14),
                Text(_account.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              ],
            ),
            const SizedBox(height: 24),
            _SectionDivider(
              title: '계정 관리',
              children: [
                _MenuRow(
                  label: '내 정보 수정',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => EditProfileScreen(account: _account)),
                  ),
                ),
                _MenuRow(
                  label: '이메일 인증',
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: verified ? AppColors.badgeGreen : AppColors.chipGrey,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      verified ? '학생 인증됨' : '미인증',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: verified ? AppColors.badgeGreenText : AppColors.textSecondary,
                      ),
                    ),
                  ),
                  onTap: verified
                      ? null
                      : () => Navigator.of(context).push(
                            MaterialPageRoute(builder: (_) => StudentVerificationHomeScreen(account: _account)),
                          ),
                ),
                _MenuRow(
                  label: '비밀번호 재설정',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => ResetPasswordEmailScreen(account: _account)),
                  ),
                ),
              ],
            ),
            _SectionDivider(
              title: '커뮤니티',
              children: [
                _MenuRow(
                  label: '내가 작성한 글',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const MyPostsScreen()),
                  ),
                ),
                _MenuRow(
                  label: '내가 작성한 댓글',
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const MyCommentsScreen()),
                  ),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.only(top: 20),
              decoration: const BoxDecoration(border: Border(top: BorderSide(color: AppColors.border))),
              child: InkWell(
                onTap: _logout,
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 6),
                  child: Text('로그아웃', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFFE0523F))),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionDivider extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _SectionDivider({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 20, bottom: 12),
      decoration: const BoxDecoration(border: Border(top: BorderSide(color: AppColors.border))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textTertiary)),
          const SizedBox(height: 4),
          ...children,
        ],
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  final String label;
  final Widget? trailing;
  final VoidCallback? onTap;
  const _MenuRow({required this.label, this.trailing, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Expanded(child: Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600))),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}
