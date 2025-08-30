class ProfileModel {
  final int id;
  final String firstName;
  final String lastName;
  final String email;
  final String? profilePictureUrl;
  final String dateOfBirth;
  final String gender;

  ProfileModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.profilePictureUrl,
    required this.dateOfBirth,
    required this.gender,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      id: json['id'],
      firstName: json['firstName'],
      lastName: json['lastName'],
      email: json['email'],
      profilePictureUrl: json['profilePictureUrl'] ?? null,
      dateOfBirth: json['dateOfBirth'],
      gender: json['gender'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'profilePictureUrl': profilePictureUrl,
      'dateOfBirth': dateOfBirth,
      'gender': gender,
    };
  }
}
