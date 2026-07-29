import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';
import '../../models/mock_data.dart';
import '../../widgets/common_widgets.dart';
import '../notification/notification_screen.dart';
import 'post_detail_screen.dart';
import 'post_create_screen.dart';

class CommunityHomeScreen extends StatefulWidget {
  const CommunityHomeScreen({super.key});

  @override
  State<CommunityHomeScreen> createState() => _CommunityHomeScreenState();
}

class _CommunityHomeScreenState extends State<CommunityHomeScreen> {
  final _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                HelloMateTopBar(
                  onNotificationTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const NotificationScreen()),
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(20, 8, 20, 90),
                    children: [
                      const Text('자유게시판', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _searchController,
                        decoration: const InputDecoration(
                          hintText: '검색어를 입력하세요',
                          suffixIcon: Icon(Icons.search_rounded, color: AppColors.textTertiary),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: const [
                          Text('최신순', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13.5)),
                          Icon(Icons.keyboard_arrow_down_rounded, size: 18),
                        ],
                      ),
                      const SizedBox(height: 8),
                      for (final p in MockData.posts) _postCard(p),
                    ],
                  ),
                ),
              ],
            ),
            Positioned(
              right: 4,
              bottom: 8,
              child: FloatingActionButton(
                backgroundColor: AppColors.primaryDark,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const PostCreateScreen()),
                ),
                child: const Icon(Icons.edit_rounded, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _postCard(CommunityPost p) {
    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => PostDetailScreen(post: p)),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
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
                const CircleAvatar(radius: 16, backgroundColor: AppColors.chipGrey, child: Icon(Icons.person_outline_rounded, size: 18, color: AppColors.textSecondary)),
                const SizedBox(width: 10),
                Text(p.authorLabel, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14)),
                const SizedBox(width: 6),
                Text('${p.language} · ${p.timeAgo}', style: const TextStyle(fontSize: 12, color: AppColors.textTertiary)),
              ],
            ),
            const SizedBox(height: 10),
            Text(p.originalText, maxLines: 3, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 14, height: 1.5)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(color: AppColors.chipGrey, borderRadius: BorderRadius.circular(20)),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.translate_rounded, size: 13, color: AppColors.textSecondary),
                  SizedBox(width: 4),
                  Text('한국어 번역 보기', style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.chat_bubble_outline_rounded, size: 15, color: AppColors.textTertiary),
                const SizedBox(width: 4),
                Text('${p.commentCount}', style: const TextStyle(fontSize: 12.5, color: AppColors.textTertiary)),
                const SizedBox(width: 14),
                const Icon(Icons.favorite_border_rounded, size: 15, color: AppColors.textTertiary),
                const SizedBox(width: 4),
                Text('${p.likeCount}', style: const TextStyle(fontSize: 12.5, color: AppColors.textTertiary)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
