import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/auth_store.dart';
import '../../models/signup_options.dart';
import '../../widgets/common_widgets.dart';
import '../../widgets/auth_widgets.dart';
import '../auth/signup/major_search_screen.dart';

class EditProfileScreen extends StatefulWidget {
  final AuthAccount account;
  const EditProfileScreen({super.key, required this.account});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final _nameController = TextEditingController(text: widget.account.name);
  late String? _nationality = widget.account.nationality;
  late String? _language = widget.account.language;
  late String _studentType = widget.account.studentType ?? kStudentTypes.first;
  late int? _birthYear = widget.account.birthYear;
  late String? _major = widget.account.major;
  late String _grade = widget.account.grade ?? kGrades.first;

  bool get _canSubmit => _nameController.text.trim().isNotEmpty;

  Future<String?> _pickFromList(List<String> options) {
    return showModalBottomSheet<String>(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: options.map((o) => ListTile(title: Text(o), onTap: () => Navigator.of(context).pop(o))).toList(),
        ),
      ),
    );
  }

  Future<void> _pickBirthYear() async {
    final now = DateTime.now().year;
    final years = List.generate(50, (i) => now - 15 - i);
    final picked = await showModalBottomSheet<int>(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => SafeArea(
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
      ),
    );
    if (picked != null) setState(() => _birthYear = picked);
  }

  Future<void> _openMajorSearch() async {
    final picked = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => MajorSearchScreen(initialMajor: _major)),
    );
    if (picked != null) setState(() => _major = picked);
  }

  void _submit() {
    widget.account
      ..name = _nameController.text.trim()
      ..nationality = _nationality
      ..language = _language
      ..studentType = _studentType
      ..birthYear = _birthYear
      ..major = _major
      ..grade = _grade;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('내 정보가 수정되었어요')),
    );
    Navigator.of(context).pop();
  }

  Widget _dropdownField({
    required String? value,
    required String hint,
    required List<String> options,
    required ValueChanged<String> onPicked,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () async {
        final picked = await _pickFromList(options);
        if (picked != null) onPicked(picked);
      },
      child: InputDecorator(
        decoration: const InputDecoration(),
        child: Row(
          children: [
            Expanded(
              child: Text(
                value ?? hint,
                style: TextStyle(fontSize: 14, color: value == null ? AppColors.textTertiary : AppColors.textPrimary),
              ),
            ),
            const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.textTertiary),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackTitleBar(title: '내 정보 수정'),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('기본 정보', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 16),
                    LabeledField(
                      label: '이름',
                      field: TextField(controller: _nameController, decoration: const InputDecoration(hintText: '이름을 입력하세요')),
                    ),
                    const SizedBox(height: 20),
                    LabeledField(
                      label: '국적',
                      field: _dropdownField(
                        value: _nationality,
                        hint: '국적을 선택하세요',
                        options: kNationalities,
                        onPicked: (v) => setState(() => _nationality = v),
                      ),
                    ),
                    const SizedBox(height: 20),
                    LabeledField(
                      label: '사용 언어',
                      field: _dropdownField(
                        value: _language,
                        hint: '언어를 선택하세요',
                        options: kLanguages,
                        onPicked: (v) => setState(() => _language = v),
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
                    const SizedBox(height: 20),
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
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              child: ElevatedButton(
                onPressed: _canSubmit ? _submit : null,
                child: const Text('수정하기'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
