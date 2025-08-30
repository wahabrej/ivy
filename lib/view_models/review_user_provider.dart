import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import '../cors/constants/api_endpoints.dart';
import '../cors/services/token_storage.dart';
import '../models/mood_board_model.dart';

class MoodBoardScreenProvider extends ChangeNotifier {
  final TokenStorage _tokenStorage = TokenStorage();

  List<MoodBoardModel> _moodBoards = []; // multiple boards
  List<MoodBoardModel> get moodBoards => _moodBoards;

  Future<void> getMoodBoard() async {
    final url = Uri.parse(ApiEndpoints.moodBoard);

    try {
      final token = await _tokenStorage.getToken();

      final response = await http.get(
        url,
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(response.body);


        // data is List
        _moodBoards = (data as List)
            .map((item) => MoodBoardModel.fromJson(item))
            .toList();

        debugPrint("Mood Board Data: $_moodBoards");
        notifyListeners();
      } else {
        debugPrint("Error: ${response.statusCode}");
      }
    } catch (error) {
      debugPrint("Error: $error");
    }
  }
}
