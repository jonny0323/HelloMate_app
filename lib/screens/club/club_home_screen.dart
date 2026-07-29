import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';
import '../../models/mock_data.dart';
import '../../widgets/common_widgets.dart';
import '../notification/notification_screen.dart';
import 'club_detail_screen.dart';
import 'club_create_screen.dart';
import 'club_chat_screen.dart';

class ClubHomeScreen extends StatefulWidget {
  const ClubHomeScreen({super.key});

  @override
  State<ClubHomeScreen> createState() => _ClubHomeScreenState();
}

class _ClubHomeScreenState extends State<ClubHomeScreen> {
  bool _showAllTab = true; // true = 전체 클럽, false = 내 클럽
  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            HelloMateTopBar(
              onNotificationTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const NotificationScreen()),
              ),
            ),
            _buildTabBar(),
            Expanded(child: _showAllTab ? _buildAllClubsTab() : _buildMyClubsTab()),
          ],
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          _tabButton('전체 클럽', true),
          _tabButton('내 클럽', false),
        ],
      ),
    );
  }

  Widget _tabButton(String label, bool value) {
    final selected = _showAllTab == value;
    return InkWell(
      onTap: () => setState(() => _showAllTab = value),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4),
        margin: const EdgeInsets.only(right: 24),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: selected ? AppColors.primaryDark : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
            color: selected ? AppColors.textPrimary : AppColors.textTertiary,
          ),
        ),
      ),
    );
  }

  Widget _buildAllClubsTab() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        InkWell(
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const ClubCreateScreen()),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.mintBg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('나만의 클럽을\n만들어보세요',
                          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, height: 1.3)),
                      SizedBox(height: 6),
                      Text('취향이 맞는 메이트들과 만날 수 있어요.',
                          style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
                    ],
                  ),
                ),
                const Icon(Icons.groups_rounded, size: 40, color: AppColors.primary),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        const Text('클럽 둘러보기', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
        const SizedBox(height: 10),
        TextField(
          controller: _searchController,
          decoration: const InputDecoration(
            hintText: '클럽명으로 검색하세요.',
            suffixIcon: Icon(Icons.search_rounded, color: AppColors.textTertiary),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: const [
            Text('최신순', style: TextStyle(fontWeight: FontWeight.w600)),
            Icon(Icons.keyboard_arrow_down_rounded, size: 18),
          ],
        ),
        const SizedBox(height: 8),
        _clubCard(MockData.soccerClub, statusLabel: '참여 가능', filled: true),
        _clubCard(MockData.soccerClub, statusLabel: '참여 중', filled: true),
        _clubCard(MockData.soccerClubClosed, statusLabel: '마감', filled: false),
      ],
    );
  }

  Widget _buildMyClubsTab() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        Text('가입한 클럽  ${MockData.myClubs.length}',
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
        const SizedBox(height: 12),
        for (final club in MockData.myClubs) _myClubCard(club),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
          decoration: BoxDecoration(
            color: AppColors.mintBg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.primaryLight.withOpacity(0.4), style: BorderStyle.solid),
          ),
          child: Column(
            children: [
              const Icon(Icons.explore_outlined, size: 34, color: AppColors.primary),
              const SizedBox(height: 10),
              const Text('더 많은 클럽을 찾고 싶나요?',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
              const SizedBox(height: 4),
              const Text('다른 클럽들을 확인해보세요.',
                  style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
              const SizedBox(height: 14),
              OutlinedButton(
                onPressed: () => setState(() => _showAllTab = true),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primaryDark,
                  side: const BorderSide(color: AppColors.primaryDark),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                ),
                child: const Text('클럽 둘러보기', style: TextStyle(fontWeight: FontWeight.w700)),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _clubCard(Club club, {required String statusLabel, required bool filled}) {
    final closed = club.status == ClubStatus.closed;
    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => ClubDetailScreen(club: club)),
      ),
      child: Opacity(
        opacity: closed ? 0.55 : 1,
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
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(club.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                  ),
                  StatusBadge(label: statusLabel, filled: filled),
                ],
              ),
              const SizedBox(height: 4),
              Text(club.description,
                  maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
              const SizedBox(height: 12),
              ProgressBarWithLabel(
                current: club.currentMembers,
                max: club.maxMembers,
                rightLabel: closed ? null : '${club.currentMembers}/${club.maxMembers}',
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(closed ? Icons.event_busy_rounded : Icons.calendar_today_outlined,
                      size: 14, color: AppColors.textSecondary),
                  const SizedBox(width: 4),
                  Text(closed ? '모집 종료' : '마감일: ${club.deadline}',
                      style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _myClubCard(Club club) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(club.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          Text(club.description,
              maxLines: 1, overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
          const SizedBox(height: 12),
          ProgressBarWithLabel(
            current: club.currentMembers,
            max: club.maxMembers,
            rightLabel: '${club.currentMembers}/${club.maxMembers}',
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.calendar_today_outlined, size: 14, color: AppColors.textSecondary),
              const SizedBox(width: 4),
              Text('마감일: ${club.deadline}', style: const TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => ClubChatScreen(club: club)),
                  ),
                  icon: const Icon(Icons.chat_bubble_outline_rounded, size: 18),
                  label: const Text('채팅'),
                  style: ElevatedButton.styleFrom(minimumSize: const Size.fromHeight(42)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _confirmLeave(club),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size.fromHeight(42),
                    foregroundColor: AppColors.textPrimary,
                    side: const BorderSide(color: AppColors.border),
                  ),
                  child: const Text('나가기'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _confirmLeave(Club club) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('클럽에서 나가시겠어요?'),
        content: Text('"${club.name}" 클럽에서 나가면 채팅방 기록도 더 이상 볼 수 없어요.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('취소')),
          TextButton(
            onPressed: () {
              setState(() => MockData.myClubs.remove(club));
              Navigator.pop(ctx);
            },
            child: const Text('나가기', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
