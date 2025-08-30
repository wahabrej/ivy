import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import '../cors/constants/api_endpoints.dart';
import '../cors/services/token_storage.dart';

class VotingScreenProvider extends ChangeNotifier {
  final TokenStorage _tokenStorage = TokenStorage();

  String type = "RESTAURANT";
  String? _title;
  List<int> _entityIds = [];
  List<String> _timeSlots = [];
  List<int> _friendIds = [];
  bool _isLoading = false;
  String? _errorMessage;

  // 🔹 Getters
  String? get title => _title;
  List<int> get entityIds => _entityIds;
  List<String> get timeSlots => _timeSlots;
  List<int> get friendIds => _friendIds;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // 🔹 Setters
  void setTitle(String title) {
    _title = title;
    notifyListeners();
  }

  void setEntityIds(List<int> ids) {
    _entityIds = ids;
    notifyListeners();
  }

  // ✅ Accept DateTime objects and remove milliseconds
  void setTimeSlots(DateTime slot1, DateTime slot2) {
    _timeSlots = [
      slot1.toIso8601String().split('.').first,
      slot2.toIso8601String().split('.').first,
    ];
    notifyListeners();
  }

  void setFriendIds(List<int> ids) {
    _friendIds = ids;
    notifyListeners();
  }

  // 🔹 Submit vote to backend
  Future<void> submitVote() async {
    _isLoading = true;
    notifyListeners();

    try {
      final token = await _tokenStorage.getToken();
      final body = jsonEncode({
        "type": type,
        "title": _title,
        "entityIds": _entityIds,
        "timeSlots": _timeSlots,
        "friendIds": _friendIds,
      });

      debugPrint("the body is $body");
      debugPrint("the token is $token");

      final response = await http.post(
        Uri.parse(ApiEndpoints.votingCreate),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token',
        },
        body: body,
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        debugPrint("Vote submitted successfully");
      } else {
        _errorMessage =
        "Error submitting vote: ${response.statusCode} ${response.body}";
        debugPrint(_errorMessage);
      }
    } catch (e) {
      _errorMessage = e.toString();
      debugPrint("Error submitting vote: $_errorMessage");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
