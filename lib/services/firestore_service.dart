import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/service_item.dart';

class FirestoreService {
  final CollectionReference _servicesRef =
  FirebaseFirestore.instance.collection('services');

  Stream<List<ServiceItem>> streamServices() {
    return _servicesRef
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => ServiceItem.fromFirestore(doc))
        .toList());
  }

  Future<void> addService(ServiceItem item) async {
    await _servicesRef.add(item.toMap());
  }

  Future<void> updateService(ServiceItem item) async {
    await _servicesRef.doc(item.id).update({
      'title': item.title,
      'category': item.category,
      'description': item.description,
      'price': item.price,
      'iconKey': item.iconKey,
    });
  }

  Future<void> deleteService(String id) async {
    await _servicesRef.doc(id).delete();
  }
}