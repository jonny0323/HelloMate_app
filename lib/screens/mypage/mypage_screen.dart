import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

/// 참고로 주신 스크린샷에는 '마이페이지' 화면 디자인이 포함되어 있지 않아,
/// 하단 탭 구조를 완성하기 위해 다른 화면들과 톤을 맞춰 간단히 구성했습니다.
class MyPageScreen extends StatelessWidget {
  const MyPageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          children: [
            const HelloMateTopBar(),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(color: AppColors.mintBg, borderRadius: BorderRadius.circular(16)),
              child: Row(
                children: [
                  const CircleAvatar(radius: 28, backgroundColor: Colors.white, child: Icon(Icons.person_rounded, size: 30, color: AppColors.primaryDark)),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Ji-won Kim', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                        SizedBox(height: 3),
                        Text('국제교류처 국제 홍보대사', style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded, color: AppColors.textTertiary),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('내 활동', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            _menuTile(Icons.groups_outlined, '가입한 클럽'),
            _menuTile(Icons.forum_outlined, '작성한 게시글'),
            _menuTile(Icons.bookmark_border_rounded, '스크랩한 정보글'),
            const SizedBox(height: 24),
            const Text('설정', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            _menuTile(Icons.notifications_none_rounded, '알림 설정'),
            _menuTile(Icons.language_rounded, '언어 설정'),
            _menuTile(Icons.logout_rounded, '로그아웃'),
          ],
        ),
      ),
    );
  }

  Widget _menuTile(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 13),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.textSecondary),
          const SizedBox(width: 14),
          Expanded(child: Text(label, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.w600))),
          const Icon(Icons.chevron_right_rounded, color: AppColors.textTertiary, size: 20),
        ],
      ),
    );
  }
}
