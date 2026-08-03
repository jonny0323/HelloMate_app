enum VerificationStatus { none, pending, verified }

class AuthAccount {
  final String userId;
  String password;
  String name;
  final String email;
  String? nationality;
  String? language;
  String? studentType;
  int? birthYear;
  String? major;
  String? grade;
  VerificationStatus verification;

  AuthAccount({
    required this.userId,
    required this.password,
    required this.name,
    required this.email,
    this.nationality,
    this.language,
    this.studentType,
    this.birthYear,
    this.major,
    this.grade,
    this.verification = VerificationStatus.none,
  });
}

/// 로그인/회원가입 상태를 앱 세션 동안 메모리에 보관하는 목(mock) 저장소.
class AuthStore {
  AuthStore._();

  static final List<AuthAccount> accounts = [
    AuthAccount(
      userId: 'student123',
      password: 'pass1234',
      name: '김학생',
      email: 'student123@inu.ac.kr',
      nationality: '대한민국',
      language: '한국어',
      studentType: '학부 유학생',
      birthYear: 2001,
      major: '컴퓨터공학부',
      grade: '2학년',
      verification: VerificationStatus.verified,
    ),
  ];

  static AuthAccount? pendingAccount;

  /// 현재 로그인되어 있는 계정. 로그인 성공 시 설정되고 로그아웃 시 비워집니다.
  static AuthAccount? currentAccount;

  static bool isIdTaken(String id) => accounts.any((a) => a.userId == id);

  static AuthAccount? login(String id, String password) {
    for (final a in accounts) {
      if (a.userId == id && a.password == password) return a;
    }
    return null;
  }
}
