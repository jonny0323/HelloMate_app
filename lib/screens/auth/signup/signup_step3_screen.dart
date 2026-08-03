import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/auth_store.dart';
import '../../../models/signup_options.dart';
import '../../../widgets/common_widgets.dart';
import '../../../widgets/auth_widgets.dart';
import '../verification/student_verification_home_screen.dart';
import 'signup_draft.dart';
import 'major_search_screen.dart';
import 'terms_screen.dart';

class SignupStep3Screen extends StatefulWidget {
  final SignupDraft draft;
  const SignupStep3Screen({super.key, required this.draft});

  @override
  State<SignupStep3Screen> createState() => _SignupStep3ScreenState();
}

class _SignupStep3ScreenState extends State<SignupStep3Screen> {
  String? _major;
  late String _grade = widget.draft.grade;
  bool _agreeService = false;
  bool _agreePrivacy = false;

  bool get _agreeAll => _agreeService && _agreePrivacy;
  bool get _canSubmit => _major != null && _agreeService && _agreePrivacy;

  void _toggleAll(bool value) {
    setState(() {
      _agreeService = value;
      _agreePrivacy = value;
    });
  }

  Future<void> _openMajorSearch() async {
    final picked = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => MajorSearchScreen(initialMajor: _major)),
    );
    if (picked != null) setState(() => _major = picked);
  }

  Future<void> _openTerms(TermsScreen screen, ValueChanged<bool> onResult) async {
    final agreed = await Navigator.of(context).push<bool>(MaterialPageRoute(builder: (_) => screen));
    if (agreed == true) onResult(true);
  }

  void _submit() {
    widget.draft
      ..major = _major
      ..grade = _grade;
    final account = AuthAccount(
      userId: widget.draft.userId,
      password: widget.draft.password,
      name: widget.draft.name,
      email: widget.draft.email,
      nationality: widget.draft.nationality,
      language: widget.draft.language,
      studentType: widget.draft.studentType,
      birthYear: widget.draft.birthYear,
      major: widget.draft.major,
      grade: widget.draft.grade,
      verification: VerificationStatus.none,
    );
    AuthStore.accounts.add(account);
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => StudentVerificationHomeScreen(account: account)),
      (route) => route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackTitleBar(title: '회원가입'),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const StepProgressHeader(
                      step: 3,
                      total: 3,
                      title: '학교 정보를 입력해 주세요.',
                      subtitle: '전공과 학년에 맞는 공지를 제공하는 데 사용됩니다.',
                    ),
                    const SizedBox(height: 24),
                    LabeledField(
                      label: '전공',
                      field: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: _openMajorSearch,
                        child: InputDecorator(
                          decoration: const InputDecoration(),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _major ?? '전공을 선택하거나 검색하세요',
                                  style: TextStyle(fontSize: 14, color: _major == null ? AppColors.textTertiary : AppColors.textPrimary),
                                ),
                              ),
                              const Icon(Icons.search_rounded, size: 18, color: AppColors.textTertiary),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    LabeledField(
                      label: '학년',
                      field: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: kGrades.map((g) {
                          final selected = g == _grade;
                          return ChoiceChip(
                            label: Text(g),
                            selected: selected,
                            onSelected: (_) => setState(() => _grade = g),
                            selectedColor: AppColors.mintBg,
                            backgroundColor: Colors.white,
                            side: BorderSide(color: selected ? AppColors.primary : AppColors.border),
                            labelStyle: TextStyle(
                              color: selected ? AppColors.primaryDark : AppColors.textSecondary,
                              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                            ),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 28),
                    Container(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      decoration: const BoxDecoration(border: Border(top: BorderSide(color: AppColors.border))),
                      child: Column(
                        children: [
                          const SizedBox(height: 8),
                          InkWell(
                            onTap: () => _toggleAll(!_agreeAll),
                            child: Row(
                              children: [
                                Checkbox(value: _agreeAll, onChanged: (v) => _toggleAll(v ?? false)),
                                const Text('전체 동의', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                              ],
                            ),
                          ),
                          _AgreementRow(
                            label: '서비스 이용약관 동의(필수)',
                            checked: _agreeService,
                            onChanged: (v) => setState(() => _agreeService = v),
                            onViewTap: () => _openTerms(TermsScreen.service(), (v) => setState(() => _agreeService = v)),
                          ),
                          _AgreementRow(
                            label: '개인정보 수집 및 이용 동의(필수)',
                            checked: _agreePrivacy,
                            onChanged: (v) => setState(() => _agreePrivacy = v),
                            onViewTap: () => _openTerms(TermsScreen.privacy(), (v) => setState(() => _agreePrivacy = v)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                        side: const BorderSide(color: AppColors.border),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('이전', style: TextStyle(color: AppColors.textSecondary, fontWeight: FontWeight.w700)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton(
                      onPressed: _canSubmit ? _submit : null,
                      child: const Text('인증하기'),
                    ),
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

class _AgreementRow extends StatelessWidget {
  final String label;
  final bool checked;
  final ValueChanged<bool> onChanged;
  final VoidCallback onViewTap;

  const _AgreementRow({required this.label, required this.checked, required this.onChanged, required this.onViewTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: InkWell(
            onTap: () => onChanged(!checked),
            child: Row(
              children: [
                Checkbox(value: checked, onChanged: (v) => onChanged(v ?? false)),
                Expanded(child: Text(label, style: const TextStyle(fontSize: 13.5))),
              ],
            ),
          ),
        ),
        TextButton(
          onPressed: onViewTap,
          child: const Text('보기', style: TextStyle(fontSize: 13, color: AppColors.textTertiary, decoration: TextDecoration.underline)),
        ),
      ],
    );
  }
}
