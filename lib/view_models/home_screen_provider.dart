import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:ivy/cors/services/token_storage.dart';
import 'package:ivy/models/feed_story_model.dart';
import '../cors/constants/api_endpoints.dart';

class HomeScreenProvider extends ChangeNotifier {
  HomeScreenProvider() {
    getFeedStory();
  }

  final TokenStorage _tokenStorage = TokenStorage();
  List<FeedStoryModel> _feedStories = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<FeedStoryModel> get feedStories => _feedStories;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> getFeedStory() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final url = Uri.parse(ApiEndpoints.feedStory);
    debugPrint("API URL: $url");

    try {
      final token = await _tokenStorage.getToken();
      if (token == null) {
        _errorMessage = "Authentication token is missing";
        _isLoading = false;
        notifyListeners();
        debugPrint(_errorMessage);
        return;
      }
      debugPrint("The token is $token");

      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token',
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      );

      debugPrint("Status Code: ${response.statusCode}");
      debugPrint("Raw Response: ${response.body}");

      if (response.statusCode == 200 || response.statusCode == 201) {
        final List<dynamic> data = json.decode(response.body);
        _feedStories = data.map((item) => FeedStoryModel.fromJson(item)).toList();
        debugPrint("Loaded ${_feedStories.length} stories");
      } else {
        _errorMessage = "Failed to load stories: ${response.statusCode}";
        debugPrint(_errorMessage);
      }
    } catch (e, stackTrace) {
      _errorMessage = "Error fetching feed stories: $e";
      debugPrint(_errorMessage);
      debugPrint("Stack Trace: $stackTrace");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}