import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:ivy/cors/constants/api_endpoints.dart';
import 'package:ivy/cors/services/token_storage.dart';
import 'package:http/http.dart' as http;
import 'package:ivy/models/review_user_model.dart';

class ReviewUserProvider extends ChangeNotifier {
  final TokenStorage _tokenStorage = TokenStorage();

  List<ReviewUserModel> _reviews = [];
  List<ReviewUserModel> get reviews => _reviews;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  ReviewUserProvider() {
    fetchReviews();
  }

  Future<void> fetchReviews() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final url = Uri.parse(ApiEndpoints.reviewUser);

    try {
      final token = await _tokenStorage.getToken();
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = jsonDecode(response.body);
        _reviews = jsonList.map((e) => ReviewUserModel.fromJson(e)).toList();
        _errorMessage = null;
        debugPrint("Fetched ${_reviews.length} reviews");
      } else {
        _errorMessage = 'Failed to fetch review: ${response.statusCode}';
      }
    } catch (error) {
      _errorMessage = 'Error fetching review: $error';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> submitReview(ReviewUserModel review) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final url = Uri.parse(ApiEndpoints.reviewUser);

    try {
      final token = await _tokenStorage.getToken();
      if (token == null) {
        throw Exception('No authentication token found');
      }

      final response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: jsonEncode(review.toJson()),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final newReview = ReviewUserModel.fromJson(jsonDecode(response.body));
        _reviews.add(newReview);
        _errorMessage = null;
      } else {
        _errorMessage = 'Failed to submit review: ${response.statusCode}';
      }
    } catch (error) {
      _errorMessage = 'Error submitting review: $error';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
