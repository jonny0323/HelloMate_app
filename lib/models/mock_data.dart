import 'models.dart';

/// 스크린샷에 나온 문구를 최대한 그대로 살린 목업 데이터입니다.
class MockData {
  MockData._();

  static final Club asianFoodClub = Club(
    id: 'asian-food-lovers',
    name: '아시아 음식 러버들',
    description: '아시아 전역의 정통 맛을 사랑하는 유학생 모임입니다.',
    longDescription:
        '아시아 음식 러버들에 오신 것을 환영합니다! ☕ 저희는 아시아 전역의 정통 맛을 사랑하는 유학생 모임입니다.\n\n'
        '고향의 맛이 그립거나 새로운 요리에 도전하고 싶으신 분들을 위해, 저희는 매주 맛집 탐방, 요리 교실, '
        '그리고 최고의 식재료를 찾기 위한 마켓 투어를 진행합니다.\n\n'
        '매주 금요일 저녁 7시 저녁 모임\n정통 레시피 공유 및 요리 교실\n신입생들을 위한 지원 커뮤니티',
    currentMembers: 18,
    maxMembers: 25,
    deadline: '10월 24일, 18:00',
    status: ClubStatus.joinable,
    isJoined: true,
  );

  static final Club soccerClub = Club(
    id: 'evening-soccer',
    name: '저녁 축구 경기',
    description: '서울의 숨은 명소를 함께 찾아봐요...',
    longDescription: '서울의 숨은 명소를 함께 찾아봐요. 매주 저녁 함께 운동하고 친목을 다지는 모임입니다.',
    currentMembers: 22,
    maxMembers: 25,
    deadline: '10월 24일, 18:00',
    status: ClubStatus.joined,
    isJoined: true,
  );

  static final Club soccerClubClosed = Club(
    id: 'evening-soccer-closed',
    name: '저녁 축구 경기',
    description: '서울의 숨은 명소를 함께 찾아봐요...',
    longDescription: '서울의 숨은 명소를 함께 찾아봐요. 매주 저녁 함께 운동하고 친목을 다지는 모임입니다.',
    currentMembers: 25,
    maxMembers: 25,
    deadline: '모집 종료',
    status: ClubStatus.closed,
  );

  static List<Club> allClubs = [soccerClub, soccerClub, soccerClubClosed];
  static List<Club> myClubs = [soccerClub, soccerClub];

  static final List<ChatMessage> asianFoodChat = [
    ChatMessage(sender: 'system', text: '알렉스님이 들어왔습니다', time: '', isSystem: true),
    ChatMessage(sender: 'system', text: '김민지님이 들어왔습니다', time: '', isSystem: true),
    ChatMessage(
      sender: '사라',
      text: '5번가에 새로 생긴 라멘집 가보신 분 있나요? 돈코츠 라멘이 정말 맛있다고 들었어요! 🍜',
      time: '오후 7:14',
    ),
    ChatMessage(
      sender: '알렉스',
      text: '저 어제 갔다 왔어요! 국물이 정말 진하더라고요. 다음 모임은 꼭 거기서 해요.',
      time: '오후 7:14',
    ),
    ChatMessage(
      sender: '나',
      text: '좋은 생각이네요! 저 이번 주 금요일 저녁에 시간 되는데 같이 가실 분 있나요? 👋',
      time: '오후 7:14',
      isMine: true,
    ),
  ];

  static final List<Notice> notices = [
    Notice(
      id: 'insurance',
      category: '국제교류처',
      title: '2024학년도 외국인 유학생 건강보험 가입 및 갱신 안내',
      date: '2024.05.20 - 2024.06.15',
      summary: '외국인 유학생 전원 대상 건강보험 신청 안내입니다.',
      body:
          '안녕하세요. 국제교류처입니다.\n\n'
          '• 신청 기간: 2026년 4월 1일 ~ 4월 30일\n'
          '• 대상: 외국인 유학생 전원 (D-2, D-4 비자)\n'
          '• 제출: 국제교류처 2층 방문 또는 이메일',
      important: true,
    ),
    Notice(
      id: 'festival',
      category: '국제교류처',
      title: '2024 글로벌 문화 교류 축제',
      date: '2024.10.15',
      summary: '다양한 음식, 공연, 네트워크 기회를 통해 모든 외국인 유학생들이 함께 교류하는 자리에 초대합니다.',
      body: '다양한 음식, 공연, 네트워크 기회를 통해 모든 외국인 유학생들이 함께 교류하는 자리에 초대합니다.',
    ),
    Notice(
      id: 'tech-expo',
      category: '학생처',
      title: '2024 혁신 기술 전시회',
      date: '2024.11.20',
      summary: '최신 기술 트렌드를 소개하고, 다양한 스타트업과의 협업...',
      body: '최신 기술 트렌드를 소개하고, 다양한 스타트업과의 협업 기회를 제공합니다.',
    ),
    Notice(
      id: 'city-forum',
      category: '장학처',
      title: '2024 지속 가능한 도시 포럼',
      date: '2024.09.05',
      summary: '지속 가능한 도시 발전을 위한 다양한 아이디어와 프로젝트를...',
      body: '지속 가능한 도시 발전을 위한 다양한 아이디어와 프로젝트를 공유하는 포럼입니다.',
    ),
  ];

  static final List<CommunityPost> posts = [
    CommunityPost(
      id: 'p1',
      authorLabel: '익명1',
      language: 'English',
      timeAgo: '10분 전',
      originalText:
          "Does anyone know a good Tteokbokki place near the central library? I'm looking for somewhere that isn't too spicy but still authentic! 🌶️",
      translatedText: '중앙 도서관 근처에 괜찮은 떡볶이집 아시는 분 있나요? 너무 맵지 않으면서 정통적인 맛집을 찾고 있어요!',
      likeCount: 3,
      commentCount: 3,
    ),
    CommunityPost(
      id: 'p2',
      authorLabel: '익명2',
      language: 'Chinese',
      timeAgo: '25분 전',
      originalText: '宿舍里的洗衣机好像坏了，有人知道该联系谁修理吗？所有的机器显示屏都显示错误代码 E4。😭',
      translatedText: '기숙사 세탁기가 고장난 것 같아요. 수리하려면 누구에게 연락해야 하는지 아시는 분 계신가요? 모든 기계 화면에 에러 코드 E4가 떠요.',
      likeCount: 3,
      commentCount: 2,
      comments: [
        CommunityComment(authorLabel: '익명3', text: '작년에는 시험 기간에 밤 11시까지 했어요.', timeAgo: '방금 전'),
        CommunityComment(
          authorLabel: '익명4',
          text: 'The library usually stays open until 10 PM on weekdays, but during exams it might be midnight.',
          timeAgo: '방금 전',
          isTranslated: true,
          translatedText: '도서관은 평일에는 보통 밤 10시까지 열지만, 시험 기간에는 자정까지 열 수도 있어요.',
        ),
      ],
    ),
  ];

  static final InfoArticle visaGuide = InfoArticle(
    id: 'd2-visa',
    title: 'D-2 비자 연장 완벽 가이드',
    updatedDate: '2026.03.15 업데이트',
    noticeTip: '비자 만료 4개월 전부터 연장을 준비하는것을 권장해요.',
    feeLabel: '60,000원',
    durationLabel: '약 2~3주',
    steps: [
      InfoStep(number: 1, title: '만료일 확인', description: '외국인등록증 뒷면 또는 하이코리아에서 현재 체류 기간 만료일을 정확히 확인하세요.'),
      InfoStep(
        number: 2,
        title: '서류 제출',
        description: '필요 서류를 모두 준비하여 관할 출입국 관리 사무소에 제출하세요.',
        tags: ['#재학증명서', '#체류지입증'],
      ),
      InfoStep(number: 3, title: '상담 예약', description: '출입국 관리 사무소에 상담 예약을 하여 필요한 정보를 미리 확인하세요.'),
      InfoStep(number: 4, title: '비자 연장 신청', description: '정해진 기간 내에 비자 연장 신청서를 작성하여 제출하세요.'),
    ],
  );

  static final List<Map<String, String>> lifeInfoList = [
    {'title': '유학생을 위한 건강보험 선택가이드', 'date': '2024.10.20', 'views': '1200'},
    {'title': '유학생을 위한 생활비 절약 팁', 'date': '2024.10.22', 'views': '800'},
    {'title': '한국에서의 문화 체험 프로그램', 'date': '2024.10.25', 'views': '1500'},
    {'title': '유학생을 위한 취업 준비 가이드', 'date': '2024.10.28', 'views': '950'},
    {'title': '한국어 학습을 위한 추천 자료', 'date': '2024.10.30', 'views': '1100'},
  ];
}
