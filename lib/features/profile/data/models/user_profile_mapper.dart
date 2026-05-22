import '../../../../core/network/api_response.dart';
import 'user_profile_model.dart';

/// Maps `UserDto` from `/v1/auth/profile` into [UserProfileModel].
class UserProfileMapper {
  UserProfileMapper._();

  static UserProfileModel fromUserDto(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['id'] as String,
      fullName: json['fullName'] as String,
      email: json['email'] as String,
      phoneNumber: json['phoneNumber'] as String?,
      dateOfBirth: ApiResponse.parseDateTime(json['dateOfBirth']),
      gender: (json['gender'] as String?) ?? '',
      cohort: json['cohort'] as String?,
      createdAt: ApiResponse.parseDateTime(
        json['createdAt'],
        fallback: DateTime.now(),
      ),
    );
  }

  static Map<String, dynamic> toUpdatePayload(UserProfileModel profile) {
    return {
      'fullName': profile.fullName,
      if (profile.phoneNumber != null && profile.phoneNumber!.isNotEmpty)
        'phoneNumber': profile.phoneNumber,
      if (profile.gender.isNotEmpty) 'gender': profile.gender,
      if (profile.cohort != null && profile.cohort!.isNotEmpty)
        'cohort': profile.cohort,
    };
  }
}
