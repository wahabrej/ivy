class ApiEndpoints {
  ApiEndpoints._();

  static const String baseUrl = 'http://78.46.212.253:8080';
  static const String register = '$baseUrl/user/register';
  static const String login = '$baseUrl/user/login';
  static const String getGenders = '$baseUrl/user/genders';
  static const String feedStory = '$baseUrl/feed/stories';
  static String feedStoriesByCategory(String storyId) => '$baseUrl/feed/story/$storyId/reels';
  static const String favoriteRestaurant = '$baseUrl/favorites/restaurant';
  static String restaurantDetailsById(String restaurantId) => '$baseUrl/review/restaurant/$restaurantId';
  static const String reviewUser = '$baseUrl/review/user';
  static const String friendsConnection = '$baseUrl/friends';
  static const String votingAll = '$baseUrl/voting/all';
  static  String votingDetail(String id) => '$baseUrl/voting/${id}';
  static const String moodBoard = '$baseUrl/feed/moodboard';
  static  String moodBoardDetail(String id) => '$baseUrl/feed/moodboard/${id}';
  static  String friendProfileDetail(String id) => '$baseUrl/friends/${id}/profile';
  static const String profile = '$baseUrl/user/me';
  static const String friendReviewTop = '$baseUrl/review/friends/top';
  static const String votingCreate = '$baseUrl/voting/create';

}
