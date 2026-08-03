import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../theme/app_theme.dart';
import '../../models/auth_store.dart';
import '../main_shell.dart';
import 'find_password/find_password_email_screen.dart';
import 'signup/signup_step1_screen.dart';
import 'verification/student_verification_home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _idController = TextEditingController();
  final _pwController = TextEditingController();
  bool _obscure = true;
  bool _autoLogin = false;
  bool _hasError = false;

  void _submit() {
    final account = AuthStore.login(_idController.text.trim(), _pwController.text);
    if (account == null) {
      setState(() => _hasError = true);
      return;
    }
    setState(() => _hasError = false);
    if (account.verification == VerificationStatus.verified) {
      AuthStore.currentAccount = account;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const MainShell()),
        (route) => false,
      );
    } else {
      Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => StudentVerificationHomeScreen(account: account)),
      );
    }
  }

  @override
  void dispose() {
    _idController.dispose();
    _pwController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(28, 0, 28, 24),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 56),
                      _Logo(),
                      const SizedBox(height: 48),
                      const Text('아이디', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _idController,
                        textInputAction: TextInputAction.next,
                        decoration: const InputDecoration(
                          hintText: '아이디를 입력하세요',
                          prefixIcon: Icon(Icons.person_outline_rounded, color: AppColors.textTertiary),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text('비밀번호', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _pwController,
                        obscureText: _obscure,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _submit(),
                        decoration: InputDecoration(
                          hintText: '비밀번호를 입력하세요',
                          prefixIcon: const Icon(Icons.lock_outline_rounded, color: AppColors.textTertiary),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                              color: AppColors.textTertiary,
                            ),
                            onPressed: () => setState(() => _obscure = !_obscure),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: _hasError ? Colors.red : AppColors.border),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide(color: _hasError ? Colors.red : AppColors.primary, width: 1.5),
                          ),
                        ),
                      ),
                      if (_hasError) ...[
                        const SizedBox(height: 8),
                        const Row(
                          children: [
                            Icon(Icons.error_outline_rounded, size: 15, color: Colors.red),
                            SizedBox(width: 4),
                            Text('아이디 또는 비밀번호를 확인해 주세요',
                                style: TextStyle(fontSize: 12.5, color: Colors.red, fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ],
                      const SizedBox(height: 28),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                        onPressed: _submit,
                        child: const Text('로그인'),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                            onTap: () => setState(() => _autoLogin = !_autoLogin),
                            child: Row(
                              children: [
                                Checkbox(
                                  value: _autoLogin,
                                  onChanged: (v) => setState(() => _autoLogin = v ?? false),
                                  visualDensity: VisualDensity.compact,
                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                const SizedBox(width: 4),
                                const Text('자동 로그인', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).push(
                              MaterialPageRoute(builder: (_) => const FindPasswordEmailScreen()),
                            ),
                            child: const Text('비밀번호 찾기',
                                style: TextStyle(fontSize: 13, color: AppColors.textSecondary, fontWeight: FontWeight.w600)),
                          ),
                        ],
                      ),
                      const Spacer(),
                      const SizedBox(height: 24),
                      Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('아직 계정이 없으신가요? ', style: TextStyle(fontSize: 13.5, color: AppColors.textSecondary)),
                            GestureDetector(
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(builder: (_) => const SignupStep1Screen()),
                              ),
                              child: const Text('회원가입',
                                  style: TextStyle(fontSize: 13.5, color: AppColors.primaryDark, fontWeight: FontWeight.w800)),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SvgPicture.asset(
          'assets/images/hellomate_mark.svg',
          width: 64,
          height: 60,
        ),
        const SizedBox(height: 16),
        const Text('HelloMate',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.logoWordmark)),
        const SizedBox(height: 6),
        const Text('학교생활을 더 쉽고 가깝게', style: TextStyle(fontSize: 13.5, color: AppColors.textSecondary)),
      ],
    );
  }
}
