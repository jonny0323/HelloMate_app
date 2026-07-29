import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';
import '../../widgets/common_widgets.dart';

class PostDetailScreen extends StatefulWidget {
  final CommunityPost post;
  const PostDetailScreen({super.key, required this.post});

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  bool _translationVisible = true;
  bool _liked = false;
  final _commentController = TextEditingController();
  late final List<CommunityComment> _comments = List.of(widget.post.comments);

  void _addComment() {
    final text = _commentController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _comments.add(CommunityComment(authorLabel: '나(익명)', text: text, timeAgo: '방금 전'));
      _commentController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.post;
    return Scaffold(
      appBar: const BackTitleBar(title: '게시글'),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              children: [
                Row(
                  children: [
                    const CircleAvatar(radius: 20, backgroundColor: AppColors.chipGrey, child: Icon(Icons.person_outline_rounded, color: AppColors.textSecondary)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p.authorLabel, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                          Text('${p.language} · ${p.timeAgo}', style: const TextStyle(fontSize: 12, color: AppColors.textTertiary)),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => setState(() {
                        _liked = !_liked;
                        p.likeCount += _liked ? 1 : -1;
                      }),
                      icon: Icon(
                        _liked ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                        color: _liked ? Colors.redAccent : AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(p.originalText, style: const TextStyle(fontSize: 15, height: 1.6)),
                const SizedBox(height: 10),
                InkWell(
                  onTap: () => setState(() => _translationVisible = !_translationVisible),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.translate_rounded, size: 14, color: AppColors.textSecondary),
                      const SizedBox(width: 4),
                      Text(_translationVisible ? '번역 숨기기' : '번역 보기', style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
                    ],
                  ),
                ),
                if (_translationVisible) ...[
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(color: AppColors.mintBg, borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(color: AppColors.primaryDark, borderRadius: BorderRadius.circular(6)),
                              child: const Text('AI 번역', style: TextStyle(color: Colors.white, fontSize: 10.5, fontWeight: FontWeight.w700)),
                            ),
                            const SizedBox(width: 8),
                            const Text('한국어', style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(p.translatedText, style: const TextStyle(fontSize: 14, height: 1.6)),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                Row(
                  children: [
                    Icon(Icons.chat_bubble_outline_rounded, size: 15, color: AppColors.textTertiary),
                    const SizedBox(width: 4),
                    Text('${_comments.length}', style: const TextStyle(fontSize: 13, color: AppColors.textTertiary)),
                    const SizedBox(width: 14),
                    Icon(_liked ? Icons.favorite_rounded : Icons.favorite_border_rounded, size: 15, color: _liked ? Colors.redAccent : AppColors.textTertiary),
                    const SizedBox(width: 4),
                    Text('${p.likeCount}', style: const TextStyle(fontSize: 13, color: AppColors.textTertiary)),
                  ],
                ),
                const Divider(height: 30),
                Text('댓글 ${_comments.length}', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                const SizedBox(height: 12),
                for (final c in _comments) _commentTile(c),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(color: AppColors.chipGrey, borderRadius: BorderRadius.circular(8)),
                    child: const Text('익명', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _commentController,
                      decoration: const InputDecoration(hintText: '댓글 입력'),
                      onSubmitted: (_) => _addComment(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: _addComment,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(color: AppColors.primaryDark, shape: BoxShape.circle),
                      child: const Icon(Icons.arrow_upward_rounded, color: Colors.white, size: 18),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _commentTile(CommunityComment c) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.only(bottom: 12),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(c.authorLabel, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5)),
              Text(c.timeAgo, style: const TextStyle(fontSize: 11.5, color: AppColors.textTertiary)),
            ],
          ),
          const SizedBox(height: 4),
          Text(c.text, style: const TextStyle(fontSize: 13.5, height: 1.5)),
          if (c.isTranslated) ...[
            const SizedBox(height: 4),
            const Row(
              children: [
                Icon(Icons.translate_rounded, size: 12, color: AppColors.textSecondary),
                SizedBox(width: 3),
                Text('번역 숨기기', style: TextStyle(fontSize: 11.5, color: AppColors.textSecondary)),
              ],
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: AppColors.mintBg, borderRadius: BorderRadius.circular(10)),
              child: Text(c.translatedText ?? '', style: const TextStyle(fontSize: 13, height: 1.5)),
            ),
          ],
          const SizedBox(height: 6),
          const Text('답글 달기', style: TextStyle(fontSize: 12, color: AppColors.textTertiary)),
        ],
      ),
    );
  }
}
