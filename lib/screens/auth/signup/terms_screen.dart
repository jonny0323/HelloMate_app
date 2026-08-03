import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/common_widgets.dart';

class _TermsSection {
  final String heading;
  final String body;
  const _TermsSection(this.heading, this.body);
}

class TermsScreen extends StatefulWidget {
  final String title;
  final String effectiveDateLabel;
  final String intro;
  final List<_TermsSection> sections;

  const TermsScreen._({
    required this.title,
    required this.effectiveDateLabel,
    required this.intro,
    required this.sections,
  });

  factory TermsScreen.service() => const TermsScreen._(
        title: '서비스 이용약관',
        effectiveDateLabel: '시행일: 2024년 5월 20일',
        intro: 'HelloMate 서비스를 이용해 주셔서 감사합니다. 본 약관은 HelloMate가 제공하는 각종 서비스의 이용조건 및 절차에 관한 기본적인 사항을 규정합니다.',
        sections: [
          _TermsSection('1. 목적',
              '이 약관은 HelloMate(이하 "회사")가 운영하는 모바일 애플리케이션 및 관련 제반 서비스(이하 "서비스")를 이용함에 있어 회사와 이용자의 권리, 의무 및 책임사항을 규정함을 목적으로 합니다.\n\nHelloMate는 국제 학생들의 한국 생활 적응을 돕고 건강한 커뮤니티 형성을 지원하기 위해 최선을 다합니다.'),
          _TermsSection('2. 용어의 정의',
              '서비스 : 회사가 제공하는 HelloMate 어플리케이션 및 웹사이트를 통한 모든 기능\n이용자 : 본 약관에 따라 회사가 제공하는 서비스를 이용하는 회원 및 비회원\n회원 : 회사에 개인정보를 제공하여 수집 동의를 거친 후 아이디를 부여받은 자'),
          _TermsSection('3. 약관의 게시와 개정',
              '① 회사는 이 약관의 내용을 이용자가 쉽게 알 수 있도록 서비스 초기 화면에 게시합니다.\n② 회사는 "콘텐츠산업 진흥법", "전자상거래 등에서의 소비자보호에 관한 법률", "약관의 규제에 관한 법률" 등 관련 법을 위배하지 않는 범위에서 이 약관을 개정할 수 있습니다.\n③ 약관을 개정할 경우에는 적용일자 및 개정사유를 명시하여 현행약관과 함께 서비스 내에 그 적용일자 7일 전부터 공지합니다.'),
          _TermsSection('4. 서비스의 제공 및 변경',
              '공지사항 및 정보제공 : 생활 정보, 학사 일정 및 커뮤니티 업데이트 알림 서비스\n커뮤니티 및 소모임 : 국제 학생 간의 교류를 위한 자유게시판 및 클럽 활동 지원\n\n※ 회사는 기술적 사양의 변경이나 운영상의 사유로 서비스의 내용을 변경하거나 중단할 수 있으며, 이 경우 공지사항을 통해 사전 통지합니다.'),
          _TermsSection('5. 이용계약의 성립',
              '이용계약은 이용자가 약관의 내용에 대하여 동의를 하고 회원가입 신청을 한 후 회사가 이러한 신청에 대하여 승낙함으로써 체결됩니다.\n\n회사는 다음 각 호에 해당하는 신청에 대하여는 승낙을 하지 않거나 사후에 이용계약을 해지할 수 있습니다.\n\n실명이 아니거나 타인의 명의를 이용한 경우\n허위의 정보를 기재하거나 회사가 제시하는 내용을 기재하지 않은 경우\n이용자의 귀책사유로 인하여 승인이 불가능한 경우'),
        ],
      );

  factory TermsScreen.privacy() => const TermsScreen._(
        title: '개인정보 수집 및 이용 동의',
        effectiveDateLabel: '시행일: 2024년 5월 20일',
        intro: 'HelloMate는 회원가입 및 서비스 제공을 위해 아래와 같이 개인정보를 수집·이용합니다.',
        sections: [
          _TermsSection('1. 수집 항목',
              '필수 항목 : 이름, 이메일, 아이디, 비밀번호, 국적, 출생연도, 전공, 학년, 학생 인증 서류\n자동 수집 항목 : 접속 로그, 이용 기록, 기기 정보'),
          _TermsSection('2. 수집 및 이용 목적',
              '회원가입 의사 확인 및 본인(학생) 인증\n전공·학년에 맞는 공지사항 및 정보 제공\n커뮤니티·클럽 등 서비스 부정이용 방지 및 민원 처리'),
          _TermsSection('3. 보유 및 이용 기간',
              '회원 탈퇴 시까지 보유하며, 탈퇴 후에는 관련 법령에 따라 일정 기간 보관 후 지체 없이 파기합니다.'),
          _TermsSection('4. 동의 거부 권리',
              '이용자는 개인정보 수집·이용 동의를 거부할 권리가 있으며, 다만 필수 항목에 대한 동의를 거부할 경우 회원가입이 제한될 수 있습니다.'),
        ],
      );

  @override
  State<TermsScreen> createState() => _TermsScreenState();
}

class _TermsScreenState extends State<TermsScreen> {
  bool _agreed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BackTitleBar(title: widget.title),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: AppColors.scaffoldGrey, borderRadius: BorderRadius.circular(14)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.intro, style: const TextStyle(fontSize: 13.5, height: 1.55, color: AppColors.textPrimary)),
                        const SizedBox(height: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(color: AppColors.mintBg, borderRadius: BorderRadius.circular(20)),
                          child: Text(widget.effectiveDateLabel,
                              style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: AppColors.badgeGreenText)),
                        ),
                      ],
                    ),
                  ),
                  for (final s in widget.sections) ...[
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Container(width: 4, height: 16, color: AppColors.primaryDark),
                        const SizedBox(width: 8),
                        Text(s.heading, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(s.body, style: const TextStyle(fontSize: 13.5, height: 1.6, color: AppColors.textSecondary)),
                  ],
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.fromLTRB(20, 12, 20, MediaQuery.of(context).padding.bottom + 12),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  InkWell(
                    onTap: () => setState(() => _agreed = !_agreed),
                    child: Row(
                      children: [
                        Checkbox(
                          value: _agreed,
                          onChanged: (v) => setState(() => _agreed = v ?? false),
                          visualDensity: VisualDensity.compact,
                        ),
                        const SizedBox(width: 4),
                        const Text('위 약관을 모두 읽었으며 이에 동의합니다.', style: TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: _agreed ? () => Navigator.of(context).pop(true) : null,
                    child: const Text('확인'),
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
