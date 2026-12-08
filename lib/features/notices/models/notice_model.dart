/// Filter mode for the Notice Board.
enum NoticeFilterType { all, unread }

/// Immutable data model matching the Assessment Brief JSON schema.
class NoticeModel {
  const NoticeModel({
    required this.id,
    required this.category,
    required this.titleEn,
    required this.titleBn,
    required this.bodyEn,
    required this.bodyBn,
    required this.publishedAt,
    required this.isRead,
    this.attachmentUrl,
  });

  final String id;
  final String category;
  final String titleEn;
  final String titleBn;
  final String bodyEn;
  final String bodyBn;
  final String publishedAt;
  final bool isRead;

  /// Optional mock-only bonus field for notices containing a link attachment.
  final String? attachmentUrl;

  factory NoticeModel.fromJson(Map<String, dynamic> json) {
    return NoticeModel(
      id: (json['id'] ?? '').toString(),
      category: (json['category'] ?? 'general').toString(),
      titleEn: (json['title_en'] ?? '').toString(),
      titleBn: (json['title_bn'] ?? '').toString(),
      bodyEn: (json['body_en'] ?? '').toString(),
      bodyBn: (json['body_bn'] ?? '').toString(),
      publishedAt: (json['published_at'] ?? '').toString(),
      isRead: json['is_read'] == true,
      attachmentUrl: json['attachment_url']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category,
      'title_en': titleEn,
      'title_bn': titleBn,
      'body_en': bodyEn,
      'body_bn': bodyBn,
      'published_at': publishedAt,
      'is_read': isRead,
      if (attachmentUrl != null) 'attachment_url': attachmentUrl,
    };
  }

  NoticeModel copyWith({
    String? id,
    String? category,
    String? titleEn,
    String? titleBn,
    String? bodyEn,
    String? bodyBn,
    String? publishedAt,
    bool? isRead,
    String? attachmentUrl,
  }) {
    return NoticeModel(
      id: id ?? this.id,
      category: category ?? this.category,
      titleEn: titleEn ?? this.titleEn,
      titleBn: titleBn ?? this.titleBn,
      bodyEn: bodyEn ?? this.bodyEn,
      bodyBn: bodyBn ?? this.bodyBn,
      publishedAt: publishedAt ?? this.publishedAt,
      isRead: isRead ?? this.isRead,
      attachmentUrl: attachmentUrl ?? this.attachmentUrl,
    );
  }

  String localizedTitle(String languageCode) {
    if (languageCode == 'bn' && titleBn.isNotEmpty) return titleBn;
    return titleEn;
  }

  String localizedBody(String languageCode) {
    if (languageCode == 'bn' && bodyBn.isNotEmpty) return bodyBn;
    return bodyEn;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is NoticeModel &&
        other.id == id &&
        other.category == category &&
        other.titleEn == titleEn &&
        other.titleBn == titleBn &&
        other.bodyEn == bodyEn &&
        other.bodyBn == bodyBn &&
        other.publishedAt == publishedAt &&
        other.isRead == isRead &&
        other.attachmentUrl == attachmentUrl;
  }

  @override
  int get hashCode => Object.hash(
        id,
        category,
        titleEn,
        titleBn,
        bodyEn,
        bodyBn,
        publishedAt,
        isRead,
        attachmentUrl,
      );
}

/// Response wrapper for `GET /notices` and `GET /notices?filter=unread`.
class NoticeListResponse {
  const NoticeListResponse({
    required this.serverTime,
    required this.notices,
  });

  final String serverTime;
  final List<NoticeModel> notices;

  factory NoticeListResponse.fromJson(Map<String, dynamic> json) {
    final rawList = json['notices'];
    final parsed = <NoticeModel>[];
    if (rawList is List) {
      for (final item in rawList) {
        if (item is Map<String, dynamic>) {
          parsed.add(NoticeModel.fromJson(item));
        } else if (item is Map) {
          parsed.add(NoticeModel.fromJson(Map<String, dynamic>.from(item)));
        }
      }
    }
    return NoticeListResponse(
      serverTime: (json['server_time'] ?? '').toString(),
      notices: parsed,
    );
  }
}

/// Response wrapper for `POST /notices/{id}/read`.
class NoticeReadResponse {
  const NoticeReadResponse({
    required this.id,
    required this.isRead,
  });

  final String id;
  final bool isRead;

  factory NoticeReadResponse.fromJson(Map<String, dynamic> json) {
    return NoticeReadResponse(
      id: (json['id'] ?? '').toString(),
      isRead: json['is_read'] == true,
    );
  }
}
