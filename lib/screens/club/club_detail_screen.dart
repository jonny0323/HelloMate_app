import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';
import '../../widgets/common_widgets.dart';
import 'club_join_complete_screen.dart';

class ClubDetailScreen extends StatelessWidget {
  final Club club;
  const ClubDetailScreen({super.key, required this.club});

  @override
  Widget build(BuildContext context) {
    final left = club.maxMembers - club.currentMembers;
    return Scaffold(
      appBar: const BackTitleBar(title: '클럽 상세글'),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              children: [
                Text(club.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: AppColors.mintBg,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('클럽 소개', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 10),
                      Text(club.longDescription, style: const TextStyle(fontSize: 14, height: 1.6)),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('모집 현황', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                    Text(left > 0 ? '$left자리 남았어요' : '모집 마감', style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                  ],
                ),
                const SizedBox(height: 10),
                ProgressBarWithLabel(current: club.currentMembers, max: club.maxMembers),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.border),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 20,
                        backgroundColor: AppColors.primaryDark,
                        child: Text('T', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Ji-won Kim', style: TextStyle(fontWeight: FontWeight.w700)),
                            Text('국제 홍보대사', style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                        child: const Icon(Icons.chat_bubble_rounded, color: Colors.white, size: 16),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: Column(
                children: [
                  const Text('가입하면 클럽 채팅방에 참여할 수 있어요',
                      style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: club.status == ClubStatus.closed
                        ? null
                        : () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              backgroundColor: Colors.transparent,
                              builder: (_) => ClubJoinCompleteSheet(club: club),
                            );
                          },
                    child: Text(club.status == ClubStatus.closed ? '모집이 마감되었어요' : '참여하기'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
