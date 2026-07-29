import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import 'notification_settings_screen.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> with SingleTickerProviderStateMixin {
  late final TabController _tabController = TabController(length: 2, vsync: this);
  String _chatFilter = '전체';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20), onPressed: () => Navigator.of(context).maybePop()),
        title: const Text('알림'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const NotificationSettingsScreen(), fullscreenDialog: true),
            ),
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.textPrimary,
          unselectedLabelColor: AppColors.textTertiary,
          indicatorColor: AppColors.primaryDark,
          labelStyle: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15),
          tabs: const [Tab(text: '채팅'), Tab(text: '알림')],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [_chatTab(), _alertTab()],
      ),
    );
  }

  Widget _chatTab() {
    final chats = [
      ('김하늘(국제교류처 담당자)', '최신 기술 트렌드를 소개하고, 다양한 스타트업과의 협업...', '5분 전', 12, '1:1 문의'),
      ('이민수(학생처 담당자)', '학생 안전과 복지를 위한 체계적인 프로그램을 안내합니다. 궁금한 사항은 언제든지 문의해 주세요.', '10분 전', 13, '1:1 문의'),
      ('박지혜(장학처 담당자)', '장학금 신청 및 관련 정보 세션을 개최합니다. 많은 참여 부탁드립니다!', '15분 전', 0, '1:1 문의'),
      ('Asian Food Lovers', 'Min-su: 오늘 명동에서 휘궈 드실 분 계신가요?', '5분 전', 12, '클럽 채팅'),
      ('Asian Food Lovers', 'Min-su: 오늘 명동에서 휘궈 드실 분 계신가요?', '5분 전', 0, '클럽 채팅'),
    ];
    final filtered = _chatFilter == '전체' ? chats : chats.where((c) => c.$5 == _chatFilter).toList();

    return Column(
      children: [
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            itemCount: 3,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (ctx, i) {
              final label = ['전체', '1:1 문의', '클럽 채팅'][i];
              final selected = label == _chatFilter;
              return ChoiceChip(
                label: Text(label),
                selected: selected,
                onSelected: (_) => setState(() => _chatFilter = label),
                selectedColor: AppColors.primaryDark,
                backgroundColor: AppColors.chipGrey,
                labelStyle: TextStyle(
                  color: selected ? Colors.white : AppColors.textSecondary,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
                shape: StadiumBorder(side: BorderSide(color: selected ? AppColors.primaryDark : Colors.transparent)),
              );
            },
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: filtered.length,
            separatorBuilder: (_, __) => const Divider(height: 1, indent: 20, endIndent: 20),
            itemBuilder: (ctx, i) {
              final (name, preview, time, badge, _) = filtered[i];
              return ListTile(
                leading: const CircleAvatar(radius: 22, backgroundColor: AppColors.chipGrey, child: Icon(Icons.person_outline_rounded, color: AppColors.textSecondary)),
                title: Text(name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5)),
                subtitle: Text(preview, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(time, style: const TextStyle(fontSize: 11, color: AppColors.textTertiary)),
                    if (badge > 0) ...[
                      const SizedBox(height: 6),
                      CircleAvatar(radius: 9, backgroundColor: AppColors.primaryDark, child: Text('$badge', style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.w700))),
                    ],
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _alertTab() {
    final today = [
      ('공지', '새로운 캠퍼스 가이드가 업데이트 되었습니다.', '2024년도 2학기 외국인 학생을 위한 비자연장 안내 가이드를 확인하세요.', '오전 10:30'),
      ('클럽', "'서울 맛집 탐방' 클럽 참여 완료!", '이제 클럽 멤버들과 채팅을 시작할 수 있어요. 환영 인사를 건네보세요!', '오전 10:30'),
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      children: [
        const Text('오늘', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textSecondary)),
        const SizedBox(height: 10),
        for (final n in today) _alertCard(n.$1, n.$2, n.$3, n.$4, showChatButton: n.$1 == '클럽'),
        const SizedBox(height: 16),
        const Text('어제', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textSecondary)),
        const SizedBox(height: 10),
        _alertCard('공지', '새로운 캠퍼스 가이드가 업데이트 되었습니다.', '2024년도 2학기 외국인 학생을 위한 비자연장 안내 가이드를 확인하세요.', '오전 10:30'),
      ],
    );
  }

  Widget _alertCard(String tag, String title, String body, String time, {bool showChatButton = false}) {
    final tagColor = tag == '공지' ? AppColors.badgeGreen : AppColors.mintBgStrong;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(border: Border.all(color: AppColors.border), borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: tagColor, borderRadius: BorderRadius.circular(6)),
                child: Text(tag, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.badgeGreenText)),
              ),
              Text(time, style: const TextStyle(fontSize: 11, color: AppColors.textTertiary)),
            ],
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(body, style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary, height: 1.4)),
          if (showChatButton) ...[
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(minimumSize: const Size(0, 36), padding: const EdgeInsets.symmetric(horizontal: 14)),
              child: const Text('채팅방 바로가기', style: TextStyle(fontSize: 12.5)),
            ),
          ],
        ],
      ),
    );
  }
}
