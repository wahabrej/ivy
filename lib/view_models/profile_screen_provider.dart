import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

import '../cors/constants/api_endpoints.dart';
import '../cors/services/token_storage.dart';
import '../models/profile/profile_model.dart';

class ProfileScreenProvider extends ChangeNotifier {
  final TokenStorage _tokenStorage = TokenStorage();

  bool _isLoading = false;
  String? _errorMessage;
  ProfileModel? _profile;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  ProfileModel? get profile => _profile;

  Future<void> getProfileData() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final url = Uri.parse(ApiEndpoints.profile);

    try {
      final token = await _tokenStorage.getToken();
      if (token == null) {
        _errorMessage = 'No authentication token found. Please log in.';
        _isLoading = false;
        notifyListeners();
        return;
      }

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        _profile = ProfileModel.fromJson(data);
        debugPrint("Fetched email: ${_profile?.email}");
      } else {
        _errorMessage = 'Failed to fetch profile: ${response.statusCode}';
      }
    } catch (error) {
      _errorMessage = 'Error fetching profile: $error';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
