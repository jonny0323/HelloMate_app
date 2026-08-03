import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

enum _MyPostType { community, club }

class _MyPostItem {
  final _MyPostType type;
  final String timeAgo;
  final String title;
  final String snippet;
  final int likeCount;
  final int commentCount;
  final int? currentMembers;
  final int? maxMembers;
  final String? deadline;

  const _MyPostItem({
    required this.type,
    required this.timeAgo,
    required this.title,
    required this.snippet,
    this.likeCount = 0,
    this.commentCount = 0,
    this.currentMembers,
    this.maxMembers,
    this.deadline,
  });
}

const _kMyPosts = [
  _MyPostItem(
    type: _MyPostType.community,
    timeAgo: '1주일 전',
    title: '한국 음식 그리울 때 다들 어디 가세요?',
    snippet: '요즘 김치찌개가 너무 먹고 싶네요... 추천 맛집 부탁드려요!',
    likeCount: 3,
    commentCount: 3,
  ),
  _MyPostItem(
    type: _MyPostType.community,
    timeAgo: '1주일 전',
    title: '한국 음식 그리울 때 다들 어디 가세요?',
    snippet: '요즘 김치찌개가 너무 먹고 싶네요... 추천 맛집 부탁드려요!',
    likeCount: 3,
    commentCount: 3,
  ),
  _MyPostItem(
    type: _MyPostType.club,
    timeAgo: '1주일 전',
    title: '저녁 축구 경기',
    snippet: '서울의 숨은 명소를 함께 찾아봐요...',
    currentMembers: 22,
    maxMembers: 25,
    deadline: '10월 24일, 18:00',
  ),
  _MyPostItem(
    type: _MyPostType.club,
    timeAgo: '1주일 전',
    title: '저녁 축구 경기',
    snippet: '서울의 숨은 명소를 함께 찾아봐요...',
    currentMembers: 22,
    maxMembers: 25,
    deadline: '10월 24일, 18:00',
  ),
];

class MyPostsScreen extends StatefulWidget {
  const MyPostsScreen({super.key});

  @override
  State<MyPostsScreen> createState() => _MyPostsScreenState();
}

class _MyPostsScreenState extends State<MyPostsScreen> {
  int _tab = 0; // 0=전체, 1=커뮤니티, 2=클럽

  List<_MyPostItem> get _filtered {
    switch (_tab) {
      case 1:
        return _kMyPosts.where((p) => p.type == _MyPostType.community).toList();
      case 2:
        return _kMyPosts.where((p) => p.type == _MyPostType.club).toList();
      default:
        return _kMyPosts;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackTitleBar(title: '내가 작성한 글'),
      body: SafeArea(
        child: Column(
          children: [
            _buildTabBar(),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                itemCount: _filtered.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, i) => _PostCard(item: _filtered[i]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    const labels = ['전체', '커뮤니티', '클럽'];
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
      child: Row(
        children: List.generate(labels.length, (i) {
          final selected = _tab == i;
          return InkWell(
            onTap: () => setState(() => _tab = i),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
              margin: const EdgeInsets.only(right: 24),
              decoration: BoxDecoration(
                border: Border(bottom: BorderSide(color: selected ? AppColors.primaryDark : Colors.transparent, width: 2)),
              ),
              child: Text(
                labels[i],
                style: TextStyle(
                  fontSize: 14.5,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                  color: selected ? AppColors.primaryDark : AppColors.textTertiary,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _PostCard extends StatelessWidget {
  final _MyPostItem item;
  const _PostCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final isClub = item.type == _MyPostType.club;
    return Container(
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
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(color: AppColors.chipGrey, borderRadius: BorderRadius.circular(20)),
                child: Text(
                  isClub ? '클럽' : '커뮤니티',
                  style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.textSecondary),
                ),
              ),
              const Spacer(),
              Text(item.timeAgo, style: const TextStyle(fontSize: 12, color: AppColors.textTertiary)),
            ],
          ),
          const SizedBox(height: 10),
          Text(item.title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
          const SizedBox(height: 6),
          Text(item.snippet, style: const TextStyle(fontSize: 13, color: AppColors.textSecondary), maxLines: 2, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 12),
          if (isClub) ...[
            ProgressBarWithLabel(
              current: item.currentMembers!,
              max: item.maxMembers!,
              rightLabel: '${item.currentMembers}/${item.maxMembers}',
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.calendar_today_outlined, size: 13, color: AppColors.textTertiary),
                const SizedBox(width: 5),
                Text('마감일: ${item.deadline}', style: const TextStyle(fontSize: 12, color: AppColors.textTertiary)),
              ],
            ),
          ] else
            Row(
              children: [
                const Icon(Icons.favorite_border_rounded, size: 15, color: AppColors.textTertiary),
                const SizedBox(width: 4),
                Text('${item.likeCount}', style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
                const SizedBox(width: 14),
                const Icon(Icons.chat_bubble_outline_rounded, size: 14, color: AppColors.textTertiary),
                const SizedBox(width: 4),
                Text('${item.commentCount}', style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
              ],
            ),
        ],
      ),
    );
  }
}
