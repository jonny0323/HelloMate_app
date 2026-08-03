import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/signup_options.dart';
import '../../../widgets/common_widgets.dart';
import '../../../widgets/auth_widgets.dart';
import 'signup_draft.dart';
import 'signup_step3_screen.dart';

class SignupStep2Screen extends StatefulWidget {
  final SignupDraft draft;
  const SignupStep2Screen({super.key, required this.draft});

  @override
  State<SignupStep2Screen> createState() => _SignupStep2ScreenState();
}

class _SignupStep2ScreenState extends State<SignupStep2Screen> {
  String? _nationality;
  String? _language;
  late String _studentType = widget.draft.studentType;
  int? _birthYear;

  bool get _canSubmit => _nationality != null && _language != null && _birthYear != null;

  Future<void> _pickBirthYear() async {
    final now = DateTime.now().year;
    final years = List.generate(50, (i) => now - 15 - i);
    final picked = await showModalBottomSheet<int>(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return SafeArea(
          child: SizedBox(
            height: 360,
            child: Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('출생연도 선택', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: years.length,
                    itemBuilder: (context, i) => ListTile(
                      title: Text('${years[i]}년', textAlign: TextAlign.center),
                      onTap: () => Navigator.of(context).pop(years[i]),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
    if (picked != null) setState(() => _birthYear = picked);
  }

  void _next() {
    widget.draft
      ..nationality = _nationality
      ..language = _language!
      ..studentType = _studentType
      ..birthYear = _birthYear;
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => SignupStep3Screen(draft: widget.draft)),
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
                      step: 2,
                      total: 3,
                      title: '기본 정보를 알려 주세요.',
                      subtitle: '서비스 언어와 필요한 정보를 제공하는 데 사용됩니다.',
                    ),
                    const SizedBox(height: 24),
                    LabeledField(
                      label: '국적',
                      field: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () async {
                          final picked = await showModalBottomSheet<String>(
                            context: context,
                            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
                            builder: (context) => SafeArea(
                              child: ListView(
                                shrinkWrap: true,
                                children: kNationalities
                                    .map((n) => ListTile(title: Text(n), onTap: () => Navigator.of(context).pop(n)))
                                    .toList(),
                              ),
                            ),
                          );
                          if (picked != null) setState(() => _nationality = picked);
                        },
                        child: InputDecorator(
                          decoration: const InputDecoration(),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _nationality ?? '국적을 선택하세요',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: _nationality == null ? AppColors.textTertiary : AppColors.textPrimary,
                                  ),
                                ),
                              ),
                              const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.textTertiary),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    LabeledField(
                      label: '사용 언어',
                      field: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () async {
                          final picked = await showModalBottomSheet<String>(
                            context: context,
                            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
                            builder: (context) => SafeArea(
                              child: ListView(
                                shrinkWrap: true,
                                children: kLanguages
                                    .map((l) => ListTile(title: Text(l), onTap: () => Navigator.of(context).pop(l)))
                                    .toList(),
                              ),
                            ),
                          );
                          if (picked != null) setState(() => _language = picked);
                        },
                        child: InputDecorator(
                          decoration: const InputDecoration(),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _language ?? '언어를 선택하세요',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: _language == null ? AppColors.textTertiary : AppColors.textPrimary,
                                  ),
                                ),
                              ),
                              const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.textTertiary),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    LabeledField(
                      label: '학생 유형',
                      field: Column(
                        children: kStudentTypes.map((t) {
                          final selected = t == _studentType;
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: () => setState(() => _studentType = t),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: selected ? AppColors.primaryDark : AppColors.border, width: selected ? 1.5 : 1),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      selected ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded,
                                      color: selected ? AppColors.primaryDark : AppColors.textTertiary,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 10),
                                    Text(t, style: TextStyle(fontSize: 14.5, fontWeight: selected ? FontWeight.w700 : FontWeight.w500)),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 20),
                    LabeledField(
                      label: '출생연도',
                      field: InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: _pickBirthYear,
                        child: InputDecorator(
                          decoration: const InputDecoration(),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  _birthYear == null ? '출생연도를 선택하세요' : '$_birthYear년',
                                  style: TextStyle(fontSize: 14, color: _birthYear == null ? AppColors.textTertiary : AppColors.textPrimary),
                                ),
                              ),
                              const Icon(Icons.calendar_today_outlined, size: 18, color: AppColors.textTertiary),
                            ],
                          ),
                        ),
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
                      onPressed: _canSubmit ? _next : null,
                      child: const Text('다음'),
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
