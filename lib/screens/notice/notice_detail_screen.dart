import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';
import '../../widgets/common_widgets.dart';
import 'notice_inquiry_screen.dart';

class NoticeDetailScreen extends StatelessWidget {
  final Notice notice;
  const NoticeDetailScreen({super.key, required this.notice});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackTitleBar(title: '공지사항 상세'),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              children: [
                Row(
                  children: [
                    Expanded(child: Text(notice.title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, height: 1.3))),
                  ],
                ),
                const SizedBox(height: 8),
                StatusBadge(label: notice.category, filled: false),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.calendar_today_outlined, size: 13, color: AppColors.textTertiary),
                    const SizedBox(width: 4),
                    Text(notice.date, style: const TextStyle(fontSize: 12.5, color: AppColors.textTertiary)),
                  ],
                ),
                const Divider(height: 32),
                Text(notice.body, style: const TextStyle(fontSize: 14.5, height: 1.7)),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: AppColors.mintBg, borderRadius: BorderRadius.circular(8)),
                        child: const Icon(Icons.picture_as_pdf_outlined, color: AppColors.primaryDark),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('보험가입_안내문.pdf', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
                            Text('1.2 MB', style: TextStyle(fontSize: 12, color: AppColors.textTertiary)),
                          ],
                        ),
                      ),
                      const Icon(Icons.download_rounded, color: AppColors.textSecondary),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => NoticeInquiryScreen(notice: notice)),
                ),
                icon: const Icon(Icons.help_outline_rounded),
                label: const Text('담당자에게 질문하기'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  foregroundColor: AppColors.primaryDark,
                  side: const BorderSide(color: AppColors.primaryDark),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
