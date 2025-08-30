import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:ivy/cors/constants/api_endpoints.dart';
import 'package:ivy/cors/services/token_storage.dart';
import 'package:ivy/models/mood_board_detail_model.dart';
import 'package:ivy/models/mood_board_model.dart';

class MoodBoardScreenProvider extends ChangeNotifier {
  final TokenStorage _tokenStorage = TokenStorage();

  bool isLoading = false;
  String? error;

  List<MoodBoardModel> _moodBoards = [];
  List<MoodBoardModel> get moodBoards => _moodBoards;

  MoodBoardDetailModel? _moodBoardDetailModel;
  MoodBoardDetailModel? get moodBoardDetail => _moodBoardDetailModel;

  /// Fetch all mood boards
  Future<void> getMoodBoard() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final token = await _tokenStorage.getToken();
      final response = await http.get(
        Uri.parse(ApiEndpoints.moodBoard),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(response.body);

        if (data is List) {
          _moodBoards =
              data.map((item) => MoodBoardModel.fromJson(item)).toList();
        } else {
          error = "Invalid data format";
          _moodBoards = [];
        }
      } else {
        error = "Error: ${response.statusCode}";
        _moodBoards = [];
      }
    } catch (e) {
      error = "Something went wrong: $e";
      _moodBoards = [];
    }

    isLoading = false;
    notifyListeners();
  }

  /// Fetch mood board by ID and populate detail model
  Future<void> getMoodBoardById(int id) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      final token = await _tokenStorage.getToken();
      final response = await http.get(
        Uri.parse('${ApiEndpoints.moodBoard}/$id'),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(response.body);

        if (data is Map<String, dynamic>) {
          _moodBoardDetailModel = MoodBoardDetailModel.fromJson(data);
        } else {
          error = "Invalid data format";
          _moodBoardDetailModel = null;
        }
      } else {
        error = "Error: ${response.statusCode}";
        _moodBoardDetailModel = null;
      }
    } catch (e) {
      error = "Something went wrong: $e";
      _moodBoardDetailModel = null;
    }

    isLoading = false;
    notifyListeners();
  }
}
