import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../cors/constants/api_endpoints.dart';
import '../cors/services/token_storage.dart';
import '../models/favorite_restirent_model.dart';

class FavoriteRestaurantProvider extends ChangeNotifier {
  final TokenStorage _tokenStorage = TokenStorage();

  List<FavoriteResturentModel> _favoriteRestaurants = [];
  List<FavoriteResturentModel> get favoriteRestaurants => _favoriteRestaurants;

  FavoriteResturentModel? _favoriteRestaurant;
  FavoriteResturentModel? get favoriteRestaurant => _favoriteRestaurant;

  Future<void> setFavoriteRestaurant(FavoriteResturentModel favoriteRestaurant) async {
    _favoriteRestaurant = favoriteRestaurant;
    notifyListeners();
  }

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  Future<void> getFavoriteRestaurants() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final url = Uri.parse(ApiEndpoints.favoriteRestaurant);

    try {
      final token = await _tokenStorage.getToken();
      debugPrint("Fetching favorite restaurants with token: $token");

      final response = await http.get(
        url,
        // headers: {
        //   //  'Content-Type': 'application/json',
        //   'Authorization': 'Bearer $token',
        // },
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        debugPrint("The status code is ${response.statusCode}");
        final List<dynamic> jsonData = json.decode(response.body);
        _favoriteRestaurants =
            jsonData
                .map((json) => FavoriteResturentModel.fromJson(json))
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
