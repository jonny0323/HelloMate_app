import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

class PostCreateScreen extends StatefulWidget {
  const PostCreateScreen({super.key});

  @override
  State<PostCreateScreen> createState() => _PostCreateScreenState();
}

class _PostCreateScreenState extends State<PostCreateScreen> {
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();

  bool get _canPost => _titleController.text.trim().isNotEmpty && _bodyController.text.trim().isNotEmpty;

  @override
  void initState() {
    super.initState();
    _titleController.addListener(() => setState(() {}));
    _bodyController.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackTitleBar(title: '새 글 작성'),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(color: AppColors.mintBg, borderRadius: BorderRadius.circular(12)),
                    child: const Row(
                      children: [
                        Icon(Icons.auto_awesome_rounded, size: 18, color: AppColors.primaryDark),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text('AI가 다른 사용자에게 필요한 언어로 번역해드려요.', style: TextStyle(fontSize: 12.5, height: 1.4)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(color: AppColors.primaryDark, borderRadius: BorderRadius.circular(20)),
                      child: const Text('익명', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 13)),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: const [
                      Text('제목', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                      Text(' *', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w700)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  TextField(controller: _titleController, decoration: const InputDecoration(hintText: '제목을 입력하세요.')),
                  const SizedBox(height: 20),
                  const Text('내용', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _bodyController,
                    maxLines: 8,
                    decoration: const InputDecoration(hintText: '내용을 입력하세요. 어떤 언어로 작성하셔도 괜찮아요.'),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              child: ElevatedButton(
                onPressed: _canPost
                    ? () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('게시글이 등록되었어요!')),
                        );
                        Navigator.of(context).pop();
                      }
                    : null,
                child: const Text('게시하기'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
