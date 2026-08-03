import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import '../../../models/auth_store.dart';
import '../../../widgets/common_widgets.dart';
import '../../../widgets/auth_widgets.dart';
import 'signup_draft.dart';
import 'signup_step2_screen.dart';

class SignupStep1Screen extends StatefulWidget {
  const SignupStep1Screen({super.key});

  @override
  State<SignupStep1Screen> createState() => _SignupStep1ScreenState();
}

class _SignupStep1ScreenState extends State<SignupStep1Screen> {
  final _draft = SignupDraft();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _idController = TextEditingController();
  final _pwController = TextEditingController();
  final _pwConfirmController = TextEditingController();
  bool _obscure1 = true;
  bool _obscure2 = true;
  bool? _idAvailable;

  bool get _isValidEmail => RegExp(r'^[\w.+-]+@[\w-]+\.[\w.-]+$').hasMatch(_emailController.text.trim());
  bool get _hasLetterDigitSpecial =>
      RegExp(r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[!@#$%^&*(),.?":{}|<>_\-+=]).*$').hasMatch(_pwController.text);
  bool get _isValidPassword => _pwController.text.length >= 8 && _hasLetterDigitSpecial;
  bool get _isMatching => _pwController.text.isNotEmpty && _pwController.text == _pwConfirmController.text;

  bool get _canSubmit =>
      _nameController.text.trim().isNotEmpty &&
      _isValidEmail &&
      _idAvailable == true &&
      _isValidPassword &&
      _isMatching;

  void _checkId() {
    final id = _idController.text.trim();
    if (id.isEmpty) return;
    setState(() => _idAvailable = !AuthStore.isIdTaken(id));
  }

  void _next() {
    _draft
      ..name = _nameController.text.trim()
      ..email = _emailController.text.trim()
      ..userId = _idController.text.trim()
      ..password = _pwController.text;
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => SignupStep2Screen(draft: _draft)),
    );
  }

  @override
  void initState() {
    super.initState();
    for (final c in [_nameController, _emailController, _pwController, _pwConfirmController]) {
      c.addListener(() => setState(() {}));
    }
    _idController.addListener(() => setState(() => _idAvailable = null));
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _idController.dispose();
    _pwController.dispose();
    _pwConfirmController.dispose();
    super.dispose();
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
                      step: 1,
                      total: 3,
                      title: '로그인에 사용할 정보를\n입력해 주세요',
                      subtitle: '아이디와 비밀번호는 로그인할 때 사용됩니다.',
                    ),
                    const SizedBox(height: 24),
                    LabeledField(
                      label: '이름',
                      field: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextField(controller: _nameController, decoration: const InputDecoration(hintText: '이름을 입력하세요')),
                          const SizedBox(height: 6),
                          const Text('학생 인증 서류와 동일한 이름을 입력해 주세요.',
                              style: TextStyle(fontSize: 12, color: AppColors.textTertiary)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    LabeledField(
                      label: '이메일',
                      field: TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          hintText: 'example@inu.ac.kr',
                          prefixIcon: Icon(Icons.mail_outline_rounded, color: AppColors.textTertiary),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    LabeledField(
                      label: '아이디',
                      field: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: TextField(controller: _idController, decoration: const InputDecoration(hintText: '아이디를 입력하세요')),
                              ),
                              const SizedBox(width: 8),
                              _DuplicateCheckButton(onTap: _checkId),
                            ],
                          ),
                          if (_idAvailable != null) ...[
                            const SizedBox(height: 6),
                            _checkRow(
                              _idAvailable! ? '사용할 수 있는 아이디예요' : '이미 사용 중인 아이디예요',
                              _idAvailable!,
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    LabeledField(
                      label: '비밀번호',
                      field: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextField(
                            controller: _pwController,
                            obscureText: _obscure1,
                            decoration: InputDecoration(
                              hintText: '비밀번호를 입력하세요',
                              suffixIcon: IconButton(
                                icon: Icon(_obscure1 ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                    color: AppColors.textTertiary),
                                onPressed: () => setState(() => _obscure1 = !_obscure1),
                              ),
                            ),
                          ),
                          if (_pwController.text.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            Wrap(spacing: 12, children: [
                              _checkRow('8자 이상', _pwController.text.length >= 8),
                              _checkRow('영문, 숫자, 특수문자 포함', _hasLetterDigitSpecial),
                            ]),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    LabeledField(
                      label: '비밀번호 확인',
                      field: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextField(
                            controller: _pwConfirmController,
                            obscureText: _obscure2,
                            decoration: InputDecoration(
                              hintText: '비밀번호를 다시 입력하세요',
                              suffixIcon: IconButton(
                                icon: Icon(_obscure2 ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                    color: AppColors.textTertiary),
                                onPressed: () => setState(() => _obscure2 = !_obscure2),
                              ),
                            ),
                          ),
                          if (_pwConfirmController.text.isNotEmpty) ...[
                            const SizedBox(height: 6),
                            _checkRow(_isMatching ? '비밀번호가 일치해요' : '비밀번호가 일치하지 않아요', _isMatching),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
              child: ElevatedButton(
                onPressed: _canSubmit ? _next : null,
                child: const Text('다음'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _checkRow(String label, bool met) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(met ? Icons.check_circle_rounded : Icons.cancel_rounded, size: 14, color: met ? AppColors.primary : Colors.red),
        const SizedBox(width: 4),
        Text(label, style: TextStyle(fontSize: 12, color: met ? AppColors.primary : Colors.red, fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class _DuplicateCheckButton extends StatelessWidget {
  final VoidCallback onTap;
  const _DuplicateCheckButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFFEDEBFC),
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: const Padding(
          padding: EdgeInsets.symmetric(horizontal: 14, vertical: 15),
          child: Text('중복 확인', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Color(0xFF7A6FE0))),
        ),
      ),
    );
  }
}
