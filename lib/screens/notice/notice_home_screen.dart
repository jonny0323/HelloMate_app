import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';
import '../../models/mock_data.dart';
import '../../widgets/common_widgets.dart';
import '../notification/notification_screen.dart';
import 'notice_list_screen.dart';
import 'notice_detail_screen.dart';

class NoticeHomeScreen extends StatelessWidget {
  const NoticeHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final important = MockData.notices.first;
    final recent = MockData.notices;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            HelloMateTopBar(
              onNotificationTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const NotificationScreen()),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                children: [
                  const Text('놓치면 안 되는\n학교 소식',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, height: 1.3)),
                  const SizedBox(height: 16),
                  InkWell(
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(builder: (_) => NoticeDetailScreen(notice: important)),
                    ),
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: AppColors.mintBg,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const StatusBadge(label: '중요'),
                          const SizedBox(height: 10),
                          Text(important.title,
                              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, height: 1.35)),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              const Icon(Icons.schedule_rounded, size: 14, color: AppColors.textSecondary),
                              const SizedBox(width: 4),
                              Text(important.date, style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(4, (i) {
                      final active = i == 0;
                      return Container(
                        margin: const EdgeInsets.symmetric(horizontal: 3),
                        width: active ? 18 : 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: active ? AppColors.primaryDark : AppColors.border,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('최근 공지', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                      TextButton(
                        onPressed: () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => const NoticeListScreen()),
                        ),
                        child: const Text('전체보기 >', style: TextStyle(color: AppColors.textSecondary)),
                      ),
                    ],
                  ),
                  for (final n in recent) _recentNoticeCard(context, n),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _recentNoticeCard(BuildContext context, Notice notice) {
    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => NoticeDetailScreen(notice: notice)),
      ),
      child: Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(notice.title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800))),
                StatusBadge(label: notice.category, filled: false),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.calendar_today_outlined, size: 13, color: AppColors.textTertiary),
                const SizedBox(width: 4),
                Text(notice.date, style: const TextStyle(fontSize: 12, color: AppColors.textTertiary)),
              ],
            ),
            const SizedBox(height: 8),
            Text(notice.summary, maxLines: 2, overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.4)),
          ],
        ),
      ),
    );
  }
}
