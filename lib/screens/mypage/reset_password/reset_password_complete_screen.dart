import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';

class ResetPasswordCompleteScreen extends StatelessWidget {
  const ResetPasswordCompleteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldGrey,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 4,
              right: 4,
              child: IconButton(
                icon: const Icon(Icons.close_rounded, color: AppColors.textPrimary),
                onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
              ),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 140,
                    height: 140,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Positioned(
                          top: 6,
                          right: 14,
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(color: Color(0xFFC9C2F5), shape: BoxShape.circle),
                          ),
                        ),
                        Positioned(
                          bottom: 12,
                          left: 4,
                          child: Container(
                            width: 16,
                            height: 16,
                            decoration: const BoxDecoration(color: AppColors.primaryLight, shape: BoxShape.circle),
                          ),
                        ),
                        Positioned(
                          top: 30,
                          left: 0,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(color: AppColors.mintBgStrong, shape: BoxShape.circle),
                          ),
                        ),
                        Container(
                          width: 96,
                          height: 96,
                          decoration: const BoxDecoration(color: AppColors.mintBg, shape: BoxShape.circle),
                          child: Center(
                            child: Container(
                              width: 64,
                              height: 64,
                              decoration: const BoxDecoration(color: AppColors.primaryDark, shape: BoxShape.circle),
                              child: const Icon(Icons.check_rounded, color: Colors.white, size: 34),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    '비밀번호가 성공적으로\n변경되었습니다.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, height: 1.4),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
