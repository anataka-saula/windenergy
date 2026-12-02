
import 'package:windenergy/features/domain/entities/position.dart';

class PositionFirebaseModel extends Position {
  const PositionFirebaseModel({
    super.latitude,
    super.longitude,
  });

  // Conversion depuis Firestore
  factory PositionFirebaseModel.fromMap({
    required Map<String, dynamic> map,
  }) {
    return PositionFirebaseModel(
      latitude: (map['latitude'] as num).toDouble(),
      longitude: (map['longitude'] as num).toDouble(),
    );
  }

  // Conversion vers Firestore
  Map<String, dynamic> toMap() {
    return {
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}
