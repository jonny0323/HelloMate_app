import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';

class InfoEditRequestSheet extends StatefulWidget {
  final InfoArticle article;
  const InfoEditRequestSheet({super.key, required this.article});

  @override
  State<InfoEditRequestSheet> createState() => _InfoEditRequestSheetState();
}

class _InfoEditRequestSheetState extends State<InfoEditRequestSheet> {
  final _controller = TextEditingController();
  static const _maxLen = 500;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(20, 12, 20, MediaQuery.of(context).padding.bottom + 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40, height: 4,
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(4)),
            ),
          ),
          const Text('수정 요청 보내기', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          const Text('관리자에게 수정 요청을 보낼 수 있어요.',
              style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(color: AppColors.mintBg, borderRadius: BorderRadius.circular(10)),
            child: Row(
              children: [
                const Icon(Icons.description_outlined, size: 16, color: AppColors.primaryDark),
                const SizedBox(width: 8),
                Expanded(child: Text(widget.article.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700))),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Text('수정 내용', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          TextField(
            controller: _controller,
            maxLength: _maxLen,
            maxLines: 4,
            decoration: const InputDecoration(hintText: '수정이 필요한 내용을 구체적으로 작성해 주세요'),
            buildCounter: (ctx, {required currentLength, required isFocused, maxLength}) => Align(
              alignment: Alignment.centerRight,
              child: Text('$currentLength / $maxLength', style: const TextStyle(fontSize: 11, color: AppColors.textTertiary)),
            ),
          ),
          const SizedBox(height: 8),
          ElevatedButton.icon(
            onPressed: _controller.text.trim().isEmpty
                ? null
                : () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('수정 요청을 전송했어요!')),
                    );
                    Navigator.of(context).pop();
                  },
            icon: const Icon(Icons.send_rounded, size: 18),
            label: const Text('전송하기'),
          ),
        ],
      ),
    );
  }
}
