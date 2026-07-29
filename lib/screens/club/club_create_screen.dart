import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../theme/app_theme.dart';
import '../../widgets/common_widgets.dart';

class ClubCreateScreen extends StatefulWidget {
  const ClubCreateScreen({super.key});

  @override
  State<ClubCreateScreen> createState() => _ClubCreateScreenState();
}

class _ClubCreateScreenState extends State<ClubCreateScreen> {
  final _nameController = TextEditingController();
  final _descController = TextEditingController();
  int _maxMembers = 5;
  DateTime? _deadline;

  bool get _canSubmit =>
      _nameController.text.trim().isNotEmpty && _descController.text.trim().isNotEmpty && _deadline != null;

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 14)),
      firstDate: now,
      lastDate: DateTime(now.year + 3),
    );
    if (picked != null) setState(() => _deadline = picked);
  }

  @override
  void initState() {
    super.initState();
    _nameController.addListener(() => setState(() {}));
    _descController.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackTitleBar(title: '클럽 만들기'),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                children: [
                  _label('클럽 이름'),
                  TextField(controller: _nameController, decoration: const InputDecoration(hintText: '멋진 이름을 입력하세요...')),
                  const SizedBox(height: 24),
                  _label('최대 인원'),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.scaffoldGrey,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        const Expanded(child: Text('모임 정원 설정', style: TextStyle(color: AppColors.textTertiary, fontSize: 14))),
                        _stepperButton(Icons.remove_rounded, () {
                          if (_maxMembers > 2) setState(() => _maxMembers--);
                        }),
                        SizedBox(
                          width: 30,
                          child: Text('$_maxMembers', textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                        ),
                        _stepperButton(Icons.add_rounded, () => setState(() => _maxMembers++), filled: true),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  _label('모집 마감일'),
                  InkWell(
                    onTap: _pickDate,
                    child: InputDecorator(
                      decoration: const InputDecoration(),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_today_outlined, size: 18, color: AppColors.textTertiary),
                          const SizedBox(width: 10),
                          Text(
                            _deadline == null ? 'mm/dd/yyyy' : DateFormat('MM/dd/yyyy').format(_deadline!),
                            style: TextStyle(
                              color: _deadline == null ? AppColors.textTertiary : AppColors.textPrimary,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _label('클럽 소개'),
                  TextField(
                    controller: _descController,
                    maxLines: 5,
                    decoration: const InputDecoration(hintText: '어떤 활동을 어디서 하나요? 당신의 멋진 계획을 사람들에게 알려주세요...'),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              child: ElevatedButton(
                onPressed: _canSubmit
                    ? () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('클럽이 개설되었어요!')),
                        );
                        Navigator.of(context).pop();
                      }
                    : null,
                child: const Text('클럽 개설하기'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          children: [
            Text(text, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            const Text(' *', style: TextStyle(color: Colors.red, fontWeight: FontWeight.w700)),
          ],
        ),
      );

  Widget _stepperButton(IconData icon, VoidCallback onTap, {bool filled = false}) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: filled ? AppColors.primaryDark : Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: filled ? AppColors.primaryDark : AppColors.border),
        ),
        child: Icon(icon, size: 16, color: filled ? Colors.white : AppColors.textSecondary),
      ),
    );
  }
}
