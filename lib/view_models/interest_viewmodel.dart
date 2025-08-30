import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:ivy/cors/constants/api_endpoints.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../cors/services/token_storage.dart';
import '../models/interest_response.dart';

class InterestViewModel extends ChangeNotifier {

  InterestViewModel(){
    fetchInterests(); // Automatically fetch interests when the ViewModel is created
}

  List<InterestResponse> interests = [];

  // A variable to track loading state
  bool isLoading = false;

  // The error message, if any
  String? errorMessage;

  Future<void> fetchInterests() async {
    // Set loading state to true
    isLoading = true;
    notifyListeners();

    try {
      final tokenStorage = TokenStorage();
      final token = await tokenStorage.getToken();

      if (token == null) {
        errorMessage = 'Token is missing!';
        notifyListeners();
        return;
      }

      final response = await http.get(
        Uri.parse('${ApiEndpoints.baseUrl}/interests'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      debugPrint('Interest response status: ${response.body}');

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        interests = data.map((json) => InterestResponse.fromJson(json)).toList();
      } else {
        errorMessage = 'Failed to load interests. Try again later.';
      }
    } catch (e) {
      errorMessage = 'An error occurred: $e';
    }

    isLoading = false;
    notifyListeners();
  }
}
