import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/auth_store.dart';
import '../../../widgets/common_widgets.dart';

class ResetPasswordScreen extends StatefulWidget {
  final AuthAccount account;
  const ResetPasswordScreen({super.key, required this.account});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _pwController = TextEditingController();
  final _pwConfirmController = TextEditingController();
  bool _obscure1 = true;
  bool _obscure2 = true;

  bool get _hasLetterDigitSpecial =>
      RegExp(r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[!@#$%^&*(),.?":{}|<>_\-+=]).*$').hasMatch(_pwController.text);
  bool get _isValid => _pwController.text.length >= 8 && _hasLetterDigitSpecial;
  bool get _isMatching => _pwController.text.isNotEmpty && _pwController.text == _pwConfirmController.text;

  void _submit() {
    widget.account.password = _pwController.text;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('비밀번호가 변경되었어요. 다시 로그인해 주세요.')),
    );
    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  void initState() {
    super.initState();
    _pwController.addListener(() => setState(() {}));
    _pwConfirmController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _pwController.dispose();
    _pwConfirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BackTitleBar(title: '비밀번호 찾기'),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('새 비밀번호 설정', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 10),
                    const Text('안전한 사용을 위해 새로운 비밀번호를 설정해 주세요.',
                        style: TextStyle(fontSize: 13.5, color: AppColors.textSecondary)),
                    const SizedBox(height: 28),
                    const Text('새 비밀번호', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _pwController,
                      obscureText: _obscure1,
                      decoration: InputDecoration(
                        hintText: '비밀번호를 입력하세요',
                        prefixIcon: const Icon(Icons.lock_outline_rounded, color: AppColors.textTertiary),
                        suffixIcon: IconButton(
                          icon: Icon(_obscure1 ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                              color: AppColors.textTertiary),
                          onPressed: () => setState(() => _obscure1 = !_obscure1),
                        ),
                      ),
                    ),
                    if (_pwController.text.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Wrap(spacing: 12, children: [
                        _checkChip('8자 이상', _pwController.text.length >= 8),
                        _checkChip('영문, 숫자, 특수문자 포함', _hasLetterDigitSpecial),
                      ]),
                    ],
                    const SizedBox(height: 20),
                    const Text('비밀번호 확인', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _pwConfirmController,
                      obscureText: _obscure2,
                      decoration: InputDecoration(
                        hintText: '비밀번호를 다시 입력하세요',
                        prefixIcon: const Icon(Icons.lock_outline_rounded, color: AppColors.textTertiary),
                        suffixIcon: IconButton(
                          icon: Icon(_obscure2 ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                              color: AppColors.textTertiary),
                          onPressed: () => setState(() => _obscure2 = !_obscure2),
                        ),
                      ),
                    ),
                    if (_pwConfirmController.text.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      _checkChip(_isMatching ? '비밀번호가 일치해요' : '비밀번호가 일치하지 않아요', _isMatching),
                    ],
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              child: ElevatedButton(
                onPressed: _isValid && _isMatching ? _submit : null,
                child: const Text('변경하기'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _checkChip(String label, bool met) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(met ? Icons.check_circle_rounded : Icons.cancel_rounded, size: 14, color: met ? AppColors.primary : AppColors.textTertiary),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(fontSize: 12, color: met ? AppColors.primary : AppColors.textTertiary, fontWeight: FontWeight.w600)),
      ],
    );
  }
}
