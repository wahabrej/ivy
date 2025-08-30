import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:ivy/cors/constants/api_endpoints.dart';
import 'package:ivy/cors/services/token_storage.dart';
import 'package:ivy/models/friend_model.dart';

class FriendConnectionProvider extends ChangeNotifier {

  FriendConnectionProvider() {
    getFriendConnection();
  }

  List<FriendModel> _friendConnections = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<FriendModel> get friendConnections => _friendConnections;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> getFriendConnection() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final url = Uri.parse(ApiEndpoints.friendsConnection);
    try {
      final token = await TokenStorage().getToken();

      final response = await http.get(
        url,
        headers: {
          //  'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      debugPrint("the token friend $token");
      if (response.statusCode == 200 || response.statusCode == 201) {
        final List<dynamic> data = jsonDecode(response.body);
        _friendConnections = data
            .map((json) => FriendModel.fromJson(json))
            .toList();
      } else {
        _errorMessage = 'Failed to load friends: ${response.statusCode}';
      }
    } catch (error) {
      _errorMessage = 'Error: $error';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}