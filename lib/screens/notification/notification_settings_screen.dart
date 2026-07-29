import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  final Map<String, bool> _chatSettings = {
    '담당자 1:1 채팅': true,
    '클럽 그룹 채팅': true,
  };
  final Map<String, String> _chatSubtitles = {
    '담당자 1:1 채팅': '문의 및 상담 메시지 알림',
    '클럽 그룹 채팅': '가입된 클럽 멤버들과의 대화 알림',
  };

  final Map<String, bool> _serviceSettings = {
    '공지사항': true,
    '커뮤니티': true,
    '클럽활동': true,
    '생활 정보': true,
    '시스템 안내': true,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('알림 설정'),
        leading: IconButton(icon: const Icon(Icons.close_rounded), onPressed: () => Navigator.of(context).maybePop()),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        children: [
          const Text('HelloMate의 소식을 실시간으로 받아보세요.', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
          const SizedBox(height: 4),
          const Text('각 카테고리별로 알림 수신 여부를 개별적으로 설정할 수 있어요.',
              style: TextStyle(fontSize: 12.5, color: AppColors.textSecondary)),
          const SizedBox(height: 20),
          const Text('채팅 알림', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          for (final key in _chatSettings.keys) _switchTile(key, _chatSubtitles[key]!, _chatSettings[key]!, (v) => setState(() => _chatSettings[key] = v)),
          const SizedBox(height: 20),
          const Text('서비스 알림', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          for (final key in _serviceSettings.keys)
            _switchTile(
              key,
              key == '시스템 안내' ? '필수 수신 알림' : null,
              _serviceSettings[key]!,
              key == '시스템 안내' ? null : (v) => setState(() => _serviceSettings[key] = v),
            ),
        ],
      ),
    );
  }

  Widget _switchTile(String title, String? subtitle, bool value, ValueChanged<bool>? onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: AppColors.border))),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                if (subtitle != null) ...[
                  const SizedBox(height: 3),
                  Text(subtitle, style: const TextStyle(fontSize: 11.5, color: AppColors.textTertiary)),
                ],
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.white,
            activeTrackColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}
