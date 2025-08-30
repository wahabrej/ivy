import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../cors/constants/api_endpoints.dart';
import '../cors/services/token_storage.dart';
import '../models/friend_profile_detail_model.dart';

class FriendProfileDetailProvider extends ChangeNotifier {
  final TokenStorage _tokenStorage = TokenStorage();
  FriendsProfileDetail? _friendProfileDetail;

  FriendsProfileDetail? get friendProfileDetail => _friendProfileDetail;

  Future<void> fetchFriendProfileDetail(String id) async {
    final url = Uri.parse(ApiEndpoints.friendProfileDetail(id));
    final token = await _tokenStorage.getToken();

    try {
      final response = await http.get(
        url,
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        // Check if the response data is valid
        if (data != null) {
          _friendProfileDetail = FriendsProfileDetail.fromJson(data);

          debugPrint("Friend Profile Data: $_friendProfileDetail");

          notifyListeners();
        } else {
          debugPrint("Received empty data");
        }
      } else {
        debugPrint("Failed to fetch data. Status code: ${response.statusCode}");
      }
    } catch (error) {
      debugPrint("Error: $error");
    }
  }

}
