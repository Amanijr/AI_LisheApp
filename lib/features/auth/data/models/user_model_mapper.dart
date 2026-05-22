import '../../../../core/network/api_response.dart';
import 'user_model.dart';

/// Maps `/v1/auth/*` [UserDto] payloads into [UserModel].
class UserModelMapper {
  UserModelMapper._();

  static UserModel fromUserDto(Map<String, dynamic> json) {
    return UserModel.fromJson({
      'id': json['id'] as String,
      'fullName': json['fullName'] as String,
      'email': json['email'] as String,
      'phoneNumber': json['phoneNumber'] as String?,
      'dateOfBirth': ApiResponse.parseDateTime(json['dateOfBirth']).toIso8601String(),
      'gender': (json['gender'] as String?) ?? '',
      'cohort': json['cohort'] as String?,
      'profileImage': json['profileImage'] as String?,
      'height': (json['height'] as num?)?.toDouble(),
      'targetWeight': (json['targetWeight'] as num?)?.toDouble(),
      'createdAt': ApiResponse.parseDateTime(
        json['createdAt'],
        fallback: DateTime.now(),
      ).toIso8601String(),
      'updatedAt': json['updatedAt'] != null
          ? ApiResponse.parseDateTime(json['updatedAt']).toIso8601String()
          : null,
    });
  }
}
