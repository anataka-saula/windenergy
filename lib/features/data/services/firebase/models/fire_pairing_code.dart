import 'package:windenergy/features/domain/entities/pairing_code.dart';

class PairingCodeFirebaseModel extends PairingCode {
  const PairingCodeFirebaseModel({
    super.turbineId,
    super.codeHash,
    super.createdAt,
    super.expiresAt,
    super.status,
    super.validatedAt,
  });

  // Conversion depuis Firestore
  factory PairingCodeFirebaseModel.fromMap({
    required Map<String, dynamic> map,
  }) {
    return PairingCodeFirebaseModel(
      turbineId: map['turbine_id'] as int,
      codeHash: map['code_hash'] as String,
      createdAt: (map['created_at']).toDate(),
      expiresAt: (map['expires_at'] ).toDate(),
      status: map['status'] == 'valid'
          ? PairingStatus.valid
          : PairingStatus.invalid,
      validatedAt: map['validated_at'] != null
          ? (map['validated_at']).toDate()
          : null,
    );
  }

  // Conversion vers Firestore
  Map<String, dynamic> toMap() {
    return {
      'turbine_id': turbineId,
      'code_hash': codeHash,
      'status': status == PairingStatus.valid ? 'valid' : 'invalid',
      'validated_at': validatedAt != null
    ,
    };
  }
}
