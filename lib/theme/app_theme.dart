import 'package:flutter/material.dart';

/// HelloMate 브랜드 컬러 팔레트
/// 스크린샷의 다크 그린 헤더 / 민트 포인트 컬러를 기준으로 정의했습니다.
class AppColors {
  AppColors._();

  static const Color primaryDark = Color(0xFF1F5C45); // 헤더, 진한 버튼
  static const Color primary = Color(0xFF1E7A5A); // 기본 버튼 그린
  static const Color primaryLight = Color(0xFF6FBE9C); // 민트 아이콘/로고
  static const Color logoMark = Color(0xFF3AC6A0); // 브랜드 아이콘 그린
  static const Color logoWordmark = Color(0xFF15202B); // "HelloMate" 워드마크 네이비
  static const Color mintBg = Color(0xFFE3F3EC); // 연한 민트 배경 (클럽소개 박스 등)
  static const Color mintBgStrong = Color(0xFFD3ECE1);

  static const Color background = Color(0xFFFFFFFF);
  static const Color scaffoldGrey = Color(0xFFF6F7F8);

  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textTertiary = Color(0xFF9CA3AF);

  static const Color border = Color(0xFFE5E7EB);
  static const Color chipGrey = Color(0xFFF1F2F4);

  static const Color badgeGreen = Color(0xFFDCEFE6);
  static const Color badgeGreenText = Color(0xFF1E7A5A);

  static const Color chatBubbleMine = Color(0xFF1F5C45);
  static const Color chatBubbleOther = Color(0xFFF1F2F4);
}

class AppTheme {
  AppTheme._();

  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      fontFamily: 'Pretendard',
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        primary: AppColors.primary,
        background: AppColors.background,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryDark,
          foregroundColor: Colors.white,
          disabledBackgroundColor: const Color(0xFFD9DBDF),
          disabledForegroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          elevation: 0,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.scaffoldGrey,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        hintStyle: const TextStyle(color: AppColors.textTertiary, fontSize: 14),
      ),
      dividerColor: AppColors.border,
    );
  }
}
