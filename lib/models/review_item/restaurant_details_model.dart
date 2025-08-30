import '../favorite_restirent_model.dart';

class RestaurantDetailsModel {
  final UserDTO user;
  final ReviewDTO review;
  final FavoriteResturentModel favoriteResturent;

  RestaurantDetailsModel({
    required this.user,
    required this.review,
    required this.favoriteResturent,
  });

  factory RestaurantDetailsModel.fromJson(Map<String, dynamic> json) {
    return RestaurantDetailsModel(
      user: UserDTO.fromJson(json['userDTO']),
      review: ReviewDTO.fromJson(json['reviewDTO']),
      favoriteResturent: FavoriteResturentModel.fromJson(json['restaurantDTO']),
    );
  }
}

class UserDTO {
  final int? id;
  final String firstName;
  final String lastName;
  final String email;
  final String? profilePictureUrl;
  final String dateOfBirth;
  final String gender;

  UserDTO({
    this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.profilePictureUrl,
    required this.dateOfBirth,
    required this.gender,
  });

  factory UserDTO.fromJson(Map<String, dynamic> json) {
    return UserDTO(
      id: json['id'],
      firstName: json['firstName'] ?? '', // Default to empty string if null
      lastName: json['lastName'] ?? '',   // Default to empty string if null
      email: json['email'] ?? '',         // Default to empty string if null
      profilePictureUrl: json['profilePictureUrl'], // Optional, can be null
      dateOfBirth: json['dateOfBirth'] ?? '',  // Default to empty string if null
      gender: json['gender'] ?? '',           // Default to empty string if null
    );
  }
}

class ReviewDTO {
  final int? rating;
  final String comment;
  final bool superLike;
  final String createdAt;

  ReviewDTO({
    this.rating,
    required this.comment,
    required this.superLike,
    required this.createdAt,
  });

  factory ReviewDTO.fromJson(Map<String, dynamic> json) {
    return ReviewDTO(
      rating: json['rating'] ?? 0, // Default to 0 if null
      comment: json['comment'] ?? '',
      superLike: json['superLike'] ?? false,
      createdAt: json['createdAt'] ?? '',
    );
  }
}