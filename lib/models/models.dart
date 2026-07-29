enum ClubStatus { joinable, joined, closed }

class Club {
  final String id;
  final String name;
  final String description;
  final String longDescription;
  final int currentMembers;
  final int maxMembers;
  final String deadline;
  ClubStatus status;
  bool isJoined;

  Club({
    required this.id,
    required this.name,
    required this.description,
    required this.longDescription,
    required this.currentMembers,
    required this.maxMembers,
    required this.deadline,
    required this.status,
    this.isJoined = false,
  });
}

class ChatMessage {
  final String sender;
  final String text;
  final String time;
  final bool isMine;
  final bool isSystem;

  ChatMessage({
    required this.sender,
    required this.text,
    required this.time,
    this.isMine = false,
    this.isSystem = false,
  });
}

class Notice {
  final String id;
  final String category; // 국제교류처 / 학생처 / 장학처
  final String title;
  final String date;
  final String summary;
  final String body;
  final bool important;

  Notice({
    required this.id,
    required this.category,
    required this.title,
    required this.date,
    required this.summary,
    required this.body,
    this.important = false,
  });
}

class CommunityPost {
  final String id;
  final String authorLabel; // 익명1, 익명2 ...
  final String language;
  final String timeAgo;
  final String originalText;
  final String translatedText;
  int likeCount;
  int commentCount;
  final List<CommunityComment> comments;

  CommunityPost({
    required this.id,
    required this.authorLabel,
    required this.language,
    required this.timeAgo,
    required this.originalText,
    required this.translatedText,
    this.likeCount = 0,
    this.commentCount = 0,
    List<CommunityComment>? comments,
  }) : comments = comments ?? [];
}

class CommunityComment {
  final String authorLabel;
  final String text;
  final String timeAgo;
  final bool isTranslated;
  final String? translatedText;

  CommunityComment({
    required this.authorLabel,
    required this.text,
    required this.timeAgo,
    this.isTranslated = false,
    this.translatedText,
  });
}

class InfoArticle {
  final String id;
  final String title;
  final String updatedDate;
  final String noticeTip;
  final List<InfoStep> steps;
  final String feeLabel;
  final String durationLabel;

  InfoArticle({
    required this.id,
    required this.title,
    required this.updatedDate,
    required this.noticeTip,
    required this.steps,
    required this.feeLabel,
    required this.durationLabel,
  });
}

class InfoStep {
  final int number;
  final String title;
  final String description;
  final List<String> tags;

  InfoStep({
    required this.number,
    required this.title,
    required this.description,
    this.tags = const [],
  });
}
