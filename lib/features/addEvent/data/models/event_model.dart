import 'package:cloud_firestore/cloud_firestore.dart';

class EventModel {
  // 1 - event collection name
  static const String collectionName = 'Events';

  // 2 - attributes
  final String eventId;
  final String eventTitle;
  final String eventDesc;
  final String eventImg;
  final String eventCategoryName;

  final DateTime eventDate;
  final DateTime eventTime;

  // 3 - constructor
  EventModel({
    required this.eventId,
    required this.eventTitle,
    required this.eventDesc,
    required this.eventCategoryName,
    required this.eventImg,
    required this.eventDate,
    required this.eventTime,
  });

  EventModel copyWith({
    String? eventId,
    String? eventTitle,
    String? eventDesc,
    String? eventImg,
    String? eventCategoryName,
    DateTime? eventDate,
    DateTime? eventTime,
  }) {
    return EventModel(
      eventId: eventId ?? this.eventId,
      eventTitle: eventTitle ?? this.eventTitle,
      eventDesc: eventDesc ?? this.eventDesc,
      eventImg: eventImg ?? this.eventImg,
      eventCategoryName: eventCategoryName ?? this.eventCategoryName,
      eventDate: eventDate ?? this.eventDate,
      eventTime: eventTime ?? this.eventTime,
    );
  }

  // 4 - fromjson
  factory EventModel.fromJson(Map<String, dynamic> json, {String? docId}) {
    final rawId = json['id']?.toString() ?? '';
    return EventModel(
      eventId: rawId.isNotEmpty ? rawId : (docId ?? ''),
      eventTitle: json['title']?.toString() ?? '',
      eventDesc: json['desc']?.toString() ?? '',
      eventImg: json['img']?.toString() ?? '',
      eventDate: _parseDateTime(json['date']),
      eventTime: _parseDateTime(json['time']),
      eventCategoryName: json['category']?.toString() ?? '',
    );
  }

  static DateTime _parseDateTime(dynamic value) {
    if (value is Timestamp) {
      return value.toDate();
    }
    if (value is DateTime) {
      return value;
    }
    if (value is int) {
      return DateTime.fromMillisecondsSinceEpoch(value);
    }
    if (value is String) {
      return DateTime.tryParse(value) ?? DateTime.now();
    }
    return DateTime.now();
  }

  // 5 - tojson
  Map<String, dynamic> toJson() {
    return {
      'id': eventId,
      'title': eventTitle,
      'desc': eventDesc,
      'img': eventImg,
      'date': Timestamp.fromDate(eventDate),
      'time': Timestamp.fromDate(eventTime),
      'category': eventCategoryName,
    };
  }
}
