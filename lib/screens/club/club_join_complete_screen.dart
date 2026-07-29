import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';
import 'club_chat_screen.dart';

class ClubJoinCompleteSheet extends StatelessWidget {
  final Club club;
  const ClubJoinCompleteSheet({super.key, required this.club});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 28),
              Container(
                width: 84,
                height: 84,
                decoration: const BoxDecoration(color: AppColors.mintBgStrong, shape: BoxShape.circle),
                child: const Icon(Icons.check_rounded, color: AppColors.primaryDark, size: 44),
              ),
              const SizedBox(height: 24),
              const Text('클럽에 참여했어요!', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
              const SizedBox(height: 8),
              const Text('멤버들과 채팅방에서 인사해보세요.',
                  style: TextStyle(fontSize: 14, color: AppColors.textSecondary)),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (_) => ClubChatScreen(club: club)),
                      (route) => route.isFirst,
                    );
                  },
                  child: const Text('채팅방 입장하기'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
