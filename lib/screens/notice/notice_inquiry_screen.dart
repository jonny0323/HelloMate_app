import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';

class NoticeInquiryScreen extends StatefulWidget {
  final Notice notice;
  const NoticeInquiryScreen({super.key, required this.notice});

  @override
  State<NoticeInquiryScreen> createState() => _NoticeInquiryScreenState();
}

class _NoticeInquiryScreenState extends State<NoticeInquiryScreen> {
  final _controller = TextEditingController();
  late final List<ChatMessage> _messages = [
    ChatMessage(
      sender: '김하늘',
      text: '안녕하세요! 국제교류처 김하늘입니다.\n\n건강보험 신청 안내 공지사항에 대해 궁금하신 점이 있으신가요? 무엇이든 물어보세요.',
      time: '오후 7:14',
    ),
    ChatMessage(
      sender: '나',
      text: '안녕하세요. 외국인 유학생 전용 보험 가입 기간이 언제까지인지 궁금해서 연락드렸습니다.',
      time: '오후 7:14',
      isMine: true,
    ),
    ChatMessage(
      sender: '김하늘',
      text: '유학생 전용 보험은 이번 주 금요일(27일) 오후 5시까지 신청이 가능합니다. 포털 사이트에서 서류를 업로드해 주셔야 최종 접수됩니다!',
      time: '오후 7:14',
    ),
  ];

  void _send() {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(ChatMessage(sender: '나', text: text, time: '방금', isMine: true));
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Row(
          children: [
            const CircleAvatar(
              radius: 18,
              backgroundColor: AppColors.mintBg,
              child: Icon(Icons.person_rounded, color: AppColors.primaryDark),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text('김하늘', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                Text('국제교류처', style: TextStyle(fontSize: 11.5, color: AppColors.textSecondary, fontWeight: FontWeight.w400)),
              ],
            ),
          ],
        ),
        leading: IconButton(icon: const Icon(Icons.close_rounded), onPressed: () => Navigator.of(context).maybePop()),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: AppColors.mintBg,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Expanded(
                  child: Text('문의 중인 공지: ${widget.notice.title}',
                      maxLines: 1, overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
                ),
                const Icon(Icons.chevron_right_rounded, size: 18),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              itemCount: _messages.length,
              itemBuilder: (ctx, i) => _bubble(_messages[i]),
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      decoration: const InputDecoration(hintText: '메시지 보내기'),
                      onSubmitted: (_) => _send(),
                    ),
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: _send,
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: const BoxDecoration(color: AppColors.primaryDark, shape: BoxShape.circle),
                      child: const Icon(Icons.arrow_upward_rounded, color: Colors.white, size: 20),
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

  Widget _bubble(ChatMessage m) {
    return Align(
      alignment: m.isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: m.isMine ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          if (!m.isMine)
            Padding(
              padding: const EdgeInsets.only(left: 4, bottom: 3, top: 8),
              child: Text('${m.sender} (국제교류처)', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
            ),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.72),
            child: Container(
              margin: const EdgeInsets.only(bottom: 4),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: m.isMine ? AppColors.chatBubbleMine : AppColors.chatBubbleOther,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                m.text,
                style: TextStyle(fontSize: 14, height: 1.4, color: m.isMine ? Colors.white : AppColors.textPrimary),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
