import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import '../cors/constants/api_endpoints.dart';
import '../cors/services/token_storage.dart';
import '../models/review_friend_top_model.dart';

class FriendReviewTopProvider extends ChangeNotifier {
  final TokenStorage _tokenStorage = TokenStorage();
  List<ReviewFriendTopModel> _friendReviewTops = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<ReviewFriendTopModel> get friendReviewTops => _friendReviewTops;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> getFriendReviewTop() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final url = Uri.parse(ApiEndpoints.friendReviewTop);
    final token = await _tokenStorage.getToken();

    try {
      final response = await http.get(
        url,
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is List) {
          _friendReviewTops = data
              .map((item) => ReviewFriendTopModel.fromJson(item))
              .toList();
        } else {
          _friendReviewTops = [ReviewFriendTopModel.fromJson(data)];
        }
        debugPrint("Friend Review Data: $_friendReviewTops");
        debugPrint("Friend Review Data Length: ${_friendReviewTops.length}");
      } else {
        _errorMessage = 'Failed to fetch data: ${response.statusCode}';
        debugPrint(_errorMessage);
      }
    } catch (error) {
      _errorMessage = 'Error fetching friend reviews: $error';
      debugPrint(_errorMessage);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearData() {
    _friendReviewTops = [];
    _errorMessage = null;
    _isLoading = false;
    notifyListeners();
  }
}