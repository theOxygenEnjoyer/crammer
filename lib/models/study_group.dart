class StudyGroup {
  final String id;
  final String name;
  final String courseCode;
  final String description;
  final String venue;
  final String meetingTime;
  final int maxMembers;
  final int memberCount;
  final bool isJoined;
  final DateTime createdAt;

  const StudyGroup({
    required this.id,
    required this.name,
    required this.courseCode,
    this.description = '',
    this.venue = '',
    this.meetingTime = '',
    required this.maxMembers,
    required this.memberCount,
    this.isJoined = false,
    required this.createdAt,
  });

  /// Free spots remaining (used by the E8 badge).
  int get spotsLeft => maxMembers - memberCount;

  bool get isFull => spotsLeft <= 0;

  StudyGroup copyWith({
    String? name,
    String? courseCode,
    String? description,
    String? venue,
    String? meetingTime,
    int? maxMembers,
    int? memberCount,
    bool? isJoined,
  }) {
    return StudyGroup(
      id: id,
      name: name ?? this.name,
      courseCode: courseCode ?? this.courseCode,
      description: description ?? this.description,
      venue: venue ?? this.venue,
      meetingTime: meetingTime ?? this.meetingTime,
      maxMembers: maxMembers ?? this.maxMembers,
      memberCount: memberCount ?? this.memberCount,
      isJoined: isJoined ?? this.isJoined,
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'courseCode': courseCode,
        'description': description,
        'venue': venue,
        'meetingTime': meetingTime,
        'maxMembers': maxMembers,
        'memberCount': memberCount,
        'isJoined': isJoined,
        'createdAt': createdAt.toIso8601String(),
      };

  factory StudyGroup.fromJson(Map<String, dynamic> json) => StudyGroup(
        id: json['id'] as String,
        name: json['name'] as String,
        courseCode: json['courseCode'] as String,
        description: (json['description'] as String?) ?? '',
        venue: (json['venue'] as String?) ?? '',
        meetingTime: (json['meetingTime'] as String?) ?? '',
        maxMembers: json['maxMembers'] as int,
        memberCount: json['memberCount'] as int,
        isJoined: (json['isJoined'] as bool?) ?? false,
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}
