import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// 각 탭 최상단에 쓰이는 진한 그린 타이틀 바 (예: "클럽", "공지사항", "정보")
class SectionHeaderBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const SectionHeaderBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: preferredSize.height,
      width: double.infinity,
      color: AppColors.primaryDark,
      padding: const EdgeInsets.fromLTRB(20, 44, 20, 16),
      alignment: Alignment.bottomLeft,
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 26,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(96);
}

/// 홈 화면들 상단에 쓰이는 HelloMate 로고 + 알림 아이콘 바
class HelloMateTopBar extends StatelessWidget {
  final VoidCallback? onNotificationTap;
  const HelloMateTopBar({super.key, this.onNotificationTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(7),
                ),
                child: const Center(
                  child: Text(
                    'H',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 18,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'HelloMate',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF15202B),
                ),
              ),
            ],
          ),
          IconButton(
            onPressed: onNotificationTap,
            icon: const Icon(Icons.notifications_none_rounded, size: 26),
            color: AppColors.textPrimary,
          )
        ],
      ),
    );
  }
}

/// 목록형 뒤로가기 앱바 (예: "‹ 클럽 만들기")
class BackTitleBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final List<Widget>? actions;
  const BackTitleBar({super.key, required this.title, this.actions});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
        onPressed: () => Navigator.of(context).maybePop(),
      ),
      title: Text(title),
      actions: actions,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class ProgressBarWithLabel extends StatelessWidget {
  final int current;
  final int max;
  final String? rightLabel;
  const ProgressBarWithLabel({super.key, required this.current, required this.max, this.rightLabel});

  @override
  Widget build(BuildContext context) {
    final ratio = (current / max).clamp(0.0, 1.0);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (rightLabel != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('참여 인원', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                Text(rightLabel!, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
              ],
            ),
          ),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: ratio,
            minHeight: 8,
            backgroundColor: AppColors.chipGrey,
            valueColor: const AlwaysStoppedAnimation(AppColors.primary),
          ),
        ),
      ],
    );
  }
}

class StatusBadge extends StatelessWidget {
  final String label;
  final bool filled;
  const StatusBadge({super.key, required this.label, this.filled = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: filled ? AppColors.badgeGreen : AppColors.chipGrey,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: filled ? AppColors.badgeGreenText : AppColors.textSecondary,
        ),
      ),
    );
  }
}
