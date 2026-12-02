import 'package:cloud_firestore/cloud_firestore.dart';

class ServiceItem {
  final String id;
  final String title;
  final String category;
  final String description;
  final double price;
  final String iconKey;
  final String createdBy;
  final DateTime? createdAt;

  ServiceItem({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.price,
    required this.iconKey,
    required this.createdBy,
    this.createdAt,
  });

  factory ServiceItem.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ServiceItem(
      id: doc.id,
      title: data['title'] ?? '',
      category: data['category'] ?? 'General',
      description: data['description'] ?? '',
      price: (data['price'] ?? 0).toDouble(),
      iconKey: data['iconKey'] ?? 'plumbing',
      createdBy: data['createdBy'] ?? '',
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'category': category,
      'description': description,
      'price': price,
      'iconKey': iconKey,
      'createdBy': createdBy,
      'createdAt': createdAt != null
          ? Timestamp.fromDate(createdAt!)
          : FieldValue.serverTimestamp(),
    };
  }
}