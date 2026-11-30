import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseFirestoreSevice {
  static CollectionReference<EventModel> getEventsCollection() {
    return FirebaseFirestore.instance
        .collection(EventModel.collectionName)
        .withConverter<EventModel>(
          fromFirestore: (snapshot, options) =>
              EventModel.fromJson(snapshot.data()!),
          toFirestore: (event, options) => event.toJson(),
        );
  }

  static Future<void> addNewEvent(EventModel event) {
    return getEventsCollection().doc().set(event);
  }
}

class EventModel {
  // 1 - event collection name
  static const String collectionName = 'Events';

  // 2 - attributs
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

  // 4 - fromjson

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      eventId: json['id'],
      eventTitle: json['title'],
      eventDesc: json['desc'],
      eventImg: json['img'],
      eventDate: json['date'],
      eventTime: json['time'],
      eventCategoryName: json['category'],
    );
  }

  // 5 - tojson
  Map<String, dynamic> toJson() {
    return {
      'id': eventId,
      'title': eventTitle,
      'desc': eventDesc,
      'img': eventImg,
      'date': eventDate,
      'time': eventTime,
      'category' :eventCategoryName,
    };
  }
}
