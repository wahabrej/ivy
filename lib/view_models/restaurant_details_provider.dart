import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../cors/constants/api_endpoints.dart';
import '../cors/services/token_storage.dart';
import '../models/favorite_restirent_model.dart';
import '../models/review_item/restaurant_details_model.dart';  // Assuming FullResponse is here

class RestaurantDetailsProvider extends ChangeNotifier {
  final TokenStorage _tokenStorage = TokenStorage();

  List<RestaurantDetailsModel> _favoriteRestaurants = [];
  List<RestaurantDetailsModel> get favoriteRestaurants => _favoriteRestaurants;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> getFavoriteRestaurantDetails(String restaurantId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final url = Uri.parse(ApiEndpoints.restaurantDetailsById(restaurantId));

    try {
      final token = await _tokenStorage.getToken();
      debugPrint("Fetching favorite restaurants with token: $token");

      final response = await http.get(
        url,
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        debugPrint("The status code is ${response.statusCode}");

        final List<dynamic> jsonData = json.decode(response.body);

        // Map the JSON data to a list of FullResponse objects
        _favoriteRestaurants = jsonData
            .map((json) => RestaurantDetailsModel.fromJson(json))
            .toList();

        _isLoading = false;
        notifyListeners();
        debugPrint(
          "Fetched ${_favoriteRestaurants.length} favorite restaurants",
        );
      } else {
        _isLoading = false;
        _errorMessage =
        'Failed to fetch favorite restaurants: ${response.statusCode}';
        _favoriteRestaurants = [];
        notifyListeners();
        debugPrint(_errorMessage);
      }
    } catch (error) {
      _isLoading = false;
      _errorMessage = 'Error fetching favorite restaurants: $error';
      _favoriteRestaurants = [];
      notifyListeners();
      debugPrint(_errorMessage);
    }
  }
}
