import 'package:cloud_firestore/cloud_firestore.dart';

import '../../features/addEvent/data/models/event_model.dart';

class FirebaseFirestoreSevice {
  static CollectionReference<EventModel> getEventsCollection() {
    return FirebaseFirestore.instance
        .collection(EventModel.collectionName)
        .withConverter<EventModel>(
          fromFirestore: (snapshot, options) =>
              EventModel.fromJson(snapshot.data() ?? {}, docId: snapshot.id),
          toFirestore: (event, options) => event.toJson(),
        );
  }

  static Future<void> addNewEvent(EventModel event) {
    final docRef = getEventsCollection().doc();
    return docRef.set(event.copyWith(eventId: docRef.id));
  }

  static Future<void> updateEvent(EventModel event) {
    if (event.eventId.isEmpty) {
      throw ArgumentError('Event ID cannot be empty when updating an event.');
    }
    return getEventsCollection().doc(event.eventId).set(event);
  }

  static Stream<EventModel?> getEventByIdStream(String eventId) {
    if (eventId.isEmpty) {
      return Stream.value(null);
    }
    return getEventsCollection()
        .doc(eventId)
        .snapshots()
        .map((snapshot) => snapshot.data());
  }

  static Stream<List<EventModel>> getEventsStream({String? categoryName}) {
    final collection = getEventsCollection();
    final querySnapshotStream =
        (categoryName == null || categoryName.isEmpty || categoryName == 'All')
            ? collection.snapshots()
            : collection.where('category', isEqualTo: categoryName).snapshots();

    return querySnapshotStream.map(
      (snapshot) => snapshot.docs.map((doc) => doc.data()).toList(),
    );
  }
}
