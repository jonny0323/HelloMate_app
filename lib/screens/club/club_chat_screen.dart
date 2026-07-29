import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';
import '../../models/mock_data.dart';

class ClubChatScreen extends StatefulWidget {
  final Club club;
  const ClubChatScreen({super.key, required this.club});

  @override
  State<ClubChatScreen> createState() => _ClubChatScreenState();
}

class _ClubChatScreenState extends State<ClubChatScreen> {
  bool _introExpanded = true;
  final TextEditingController _controller = TextEditingController();
  late final List<ChatMessage> _messages = List.of(MockData.asianFoodChat);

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
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.club.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            const Text('멤버 24명', style: TextStyle(fontSize: 12, color: AppColors.textSecondary, fontWeight: FontWeight.w400)),
          ],
        ),
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
            child: InkWell(
              onTap: () => setState(() => _introExpanded = !_introExpanded),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.mintBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.info_outline_rounded, size: 18, color: AppColors.primaryDark),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text('클럽 소개', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14.5)),
                        ),
                        Icon(_introExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded),
                      ],
                    ),
                    if (_introExpanded) ...[
                      const SizedBox(height: 10),
                      Text(widget.club.longDescription, style: const TextStyle(fontSize: 13, height: 1.6)),
                    ],
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
              itemCount: _messages.length,
              itemBuilder: (ctx, i) {
                final m = _messages[i];
                if (m.isSystem) {
                  return Center(
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 6),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(color: AppColors.chipGrey, borderRadius: BorderRadius.circular(20)),
                      child: Text(m.text, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                    ),
                  );
                }
                return _bubble(m);
              },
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
                      decoration: const InputDecoration(
                        hintText: '메시지 보내기',
                        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      ),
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
              child: Text(m.sender, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w700)),
            ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (m.isMine)
                Padding(
                  padding: const EdgeInsets.only(right: 6, bottom: 2),
                  child: Text(m.time, style: const TextStyle(fontSize: 10.5, color: AppColors.textTertiary)),
                ),
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.68),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 4),
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  decoration: BoxDecoration(
                    color: m.isMine ? AppColors.chatBubbleMine : AppColors.chatBubbleOther,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    m.text,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.4,
                      color: m.isMine ? Colors.white : AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
              if (!m.isMine)
                Padding(
                  padding: const EdgeInsets.only(left: 6, bottom: 2),
                  child: Text(m.time, style: const TextStyle(fontSize: 10.5, color: AppColors.textTertiary)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
