import 'package:windenergy/features/domain/entities/profile.dart';

class ProfileFirebaseModel extends Profile {
  const ProfileFirebaseModel({
    super.id,
    super.email,
    super.fullName,
    super.createdAt,
  });

  // Conversion depuis Firestore
  factory ProfileFirebaseModel.fromMap({
    required Map<String, dynamic> map,
  }) {
    return ProfileFirebaseModel(
      id: map['id'] as String,
      email: map['email'] as String,
      fullName: map['full_name'] as String,
      createdAt: (map['created_at']).toDate(),
    );
  }

  // Conversion vers Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'full_name': fullName,
    };
  }
}
