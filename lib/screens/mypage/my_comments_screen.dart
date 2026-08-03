import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

class _MyComment {
  final String timeAgo;
  final String text;
  final String originalText;
  final bool isNew;

  const _MyComment({required this.timeAgo, required this.text, required this.originalText, this.isNew = false});
}

const _kGroupedComments = <String, List<_MyComment>>{
  '오늘': [
    _MyComment(
      timeAgo: '2시간 전',
      text: '저도 비슷한 경험이 있는데, 학과 사무실에 직접 방문해서 문의하시는 게 가장 빨라요! 보통 친절하게 알려주시더라고요.',
      originalText: '원문: 학생 비자 연장 서류 준비할 때 주의할 점이 있을까요?',
      isNew: true,
    ),
  ],
  '어제': [
    _MyComment(
      timeAgo: '1시간 전',
      text: '저는 온라인으로 문의해봤는데, 답변이 빠르더라고요. 서류를 미리 준비해두면 더 좋을 것 같아요!',
      originalText: '원문: 비자 연장 시 어떤 서류가 필요한가요?',
    ),
    _MyComment(
      timeAgo: '30분 전',
      text: '또한, 친구에게 조언을 구하는 것도 좋은 방법이에요. 최근 비자 연장을 한 친구가 있어서 도움이 많이 되었어요.',
      originalText: '원문: 비자 연장 절차는 어떻게 되나요?',
    ),
  ],
};

class MyCommentsScreen extends StatelessWidget {
  const MyCommentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackTitleBar(title: '내가 작성한 댓글'),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          children: [
            for (final entry in _kGroupedComments.entries) ...[
              Text(entry.key, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              for (final c in entry.value) ...[
                _CommentCard(comment: c),
                const SizedBox(height: 12),
              ],
              const SizedBox(height: 8),
            ],
          ],
        ),
      ),
    );
  }
}

class _CommentCard extends StatelessWidget {
  final _MyComment comment;
  const _CommentCard({required this.comment});

  @override
  Widget build(BuildContext context) {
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
              if (comment.isNew) ...[
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                ),
                const SizedBox(width: 6),
              ],
              Text(comment.timeAgo, style: const TextStyle(fontSize: 12, color: AppColors.textTertiary)),
            ],
          ),
          const SizedBox(height: 8),
          Text(comment.text, style: const TextStyle(fontSize: 13.5, height: 1.5)),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(color: AppColors.mintBg, borderRadius: BorderRadius.circular(10)),
            child: Text(
              comment.originalText,
              style: const TextStyle(fontSize: 12.5, color: AppColors.primaryDark),
            ),
          ),
        ],
      ),
    );
  }
}
