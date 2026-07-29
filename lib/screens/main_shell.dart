import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'notice/notice_home_screen.dart';
import 'community/community_home_screen.dart';
import 'club/club_home_screen.dart';
import 'info/info_home_screen.dart';
import 'mypage/mypage_screen.dart';

class MainShell extends StatefulWidget {
  final int initialIndex;
  const MainShell({super.key, this.initialIndex = 2});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late int _index = widget.initialIndex;

  final _tabs = const [
    NoticeHomeScreen(),
    CommunityHomeScreen(),
    ClubHomeScreen(),
    InfoHomeScreen(),
    MyPageScreen(),
  ];

  final _items = const [
    _NavItem(icon: Icons.article_outlined, activeIcon: Icons.article_rounded, label: '공지사항'),
    _NavItem(icon: Icons.forum_outlined, activeIcon: Icons.forum_rounded, label: '커뮤니티'),
    _NavItem(icon: Icons.groups_outlined, activeIcon: Icons.groups_rounded, label: '클럽'),
    _NavItem(icon: Icons.bookmark_border_rounded, activeIcon: Icons.bookmark_rounded, label: '정보'),
    _NavItem(icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded, label: '마이페이지'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _tabs),
      bottomNavigationBar: SafeArea(
        child: Container(
          height: 64,
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: AppColors.border)),
          ),
          child: Row(
            children: List.generate(_items.length, (i) {
              final selected = i == _index;
              final item = _items[i];
              return Expanded(
                child: InkWell(
                  onTap: () => setState(() => _index = i),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        selected ? item.activeIcon : item.icon,
                        size: 24,
                        color: selected ? AppColors.primary : AppColors.textTertiary,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item.label,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                          color: selected ? AppColors.primary : AppColors.textTertiary,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  const _NavItem({required this.icon, required this.activeIcon, required this.label});
}
