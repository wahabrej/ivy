import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:ivy/models/feed_story_reel_model.dart';

import '../cors/constants/api_endpoints.dart';
import '../cors/services/token_storage.dart';

class FeedStoryProvider extends ChangeNotifier {

  final TokenStorage _tokenStorage = TokenStorage();
  List<FeedStoryReelModel> _feedStoriesReels = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<FeedStoryReelModel> get feedStoriesReels => _feedStoriesReels;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> getFeedStoryReelsByStoryId(String storyId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final url = Uri.parse(ApiEndpoints.feedStoriesByCategory(storyId));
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
        _feedStoriesReels = data.map((item) => FeedStoryReelModel.fromJson(item)).toList();
        debugPrint("Loaded ${_feedStoriesReels.length} stories reels");
      } else {
        _errorMessage = "Failed to load stories reels: ${response.statusCode}";
        debugPrint(_errorMessage);
      }
    } catch (e, stackTrace) {
      _errorMessage = "Error fetching feed stories reels: $e";
      debugPrint(_errorMessage);
      debugPrint("Stack Trace: $stackTrace");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearFeedStoryReels() {
    _feedStoriesReels = [];
    notifyListeners();
  }

}