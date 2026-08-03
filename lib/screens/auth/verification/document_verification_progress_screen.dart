import 'dart:math';
import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/auth_store.dart';
import '../../../widgets/common_widgets.dart';
import 'document_verification_result_screen.dart';

class DocumentVerificationProgressScreen extends StatefulWidget {
  final AuthAccount account;
  const DocumentVerificationProgressScreen({super.key, required this.account});

  @override
  State<DocumentVerificationProgressScreen> createState() => _DocumentVerificationProgressScreenState();
}

class _DocumentVerificationProgressScreenState extends State<DocumentVerificationProgressScreen> {
  bool _checking = false;

  Future<void> _confirm() async {
    setState(() => _checking = true);
    await Future.delayed(const Duration(milliseconds: 900));
    if (!mounted) return;
    final success = Random().nextDouble() < 0.75;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => DocumentVerificationResultScreen(account: widget.account, success: success),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackTitleBar(title: '서류 인증'),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
          child: Column(
            children: [
              const Spacer(),
              Container(
                width: 96,
                height: 96,
                decoration: const BoxDecoration(color: AppColors.mintBg, shape: BoxShape.circle),
                child: Center(
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 12, offset: const Offset(0, 4))],
                    ),
                    child: const Icon(Icons.description_rounded, color: AppColors.primaryDark, size: 30),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              const _ProgressSteps(current: 1),
              const SizedBox(height: 24),
              const Text('인증 정보를 확인하고 있어요.', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              const Text(
                '제출하신 학생 서류를 꼼꼼히 확인하고 있습니다.\n검토가 완료되면 앱 푸시로 결과를 알려 드릴게요.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13.5, color: AppColors.textSecondary, height: 1.5),
              ),
              const Spacer(),
              ElevatedButton(
                onPressed: _checking ? null : _confirm,
                child: _checking
                    ? const SizedBox(
                        width: 22, height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2.4, color: Colors.white),
                      )
                    : const Text('확인'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProgressSteps extends StatelessWidget {
  final int current; // 0=제출완료, 1=검토중, 2=인증완료
  const _ProgressSteps({required this.current});

  @override
  Widget build(BuildContext context) {
    const labels = ['제출 완료', '검토 중', '인증 완료'];
    return Column(
      children: [
        Row(
          children: List.generate(3, (i) {
            final active = i <= current;
            return Expanded(
              child: Container(
                margin: EdgeInsets.only(right: i < 2 ? 6 : 0),
                height: 6,
                decoration: BoxDecoration(
                  color: active ? AppColors.primaryDark : AppColors.chipGrey,
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 8),
        Row(
          children: List.generate(3, (i) {
            final active = i <= current;
            return Expanded(
              child: Text(
                labels[i],
                textAlign: i == 0
                    ? TextAlign.left
                    : i == 2
                        ? TextAlign.right
                        : TextAlign.center,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                  color: active ? AppColors.primaryDark : AppColors.textTertiary,
                ),
              ),
            );
          }),
        ),
      ],
    );
  }
}
