import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../cors/services/token_storage.dart';
import '../models/preferences_response.dart';
import '../models/answer_request.dart';

class PreferencesProvider with ChangeNotifier {
  List<PreferencesResponse>? preferencesList;
  PreferencesResponse? currentPreference;
  bool _isLoading = false;
  bool _hasError = false;
  String _errorMessage = '';
  int _currentStep = 1;
  // Map to store selected answers: key is questionId, value is selectedOptionKey
  Map<String, String> selectedAnswers = {};

  bool get isLoading => _isLoading;
  bool get hasError => _hasError;
  String get errorMessage => _errorMessage;
  int get currentStep => _currentStep;
  List<PreferencesResponse>? get getPreferencesList => preferencesList;
  PreferencesResponse? get getCurrentPreference => currentPreference;
  Map<String, String> get getSelectedAnswers => selectedAnswers;

  // Fetch preferences data from the API
  Future<void> fetchPreferences() async {
    _isLoading = true;
    _hasError = false;
    _errorMessage = '';
    notifyListeners();
    try {
      final token = await TokenStorage().getToken();
      final response = await http.get(
        Uri.parse('http://78.46.212.253:8080/preferences/questions'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );
      debugPrint('Response data preference: ${response.body}');
      if (response.statusCode == 200) {
        List<dynamic> jsonResponse = json.decode(response.body);
        preferencesList = jsonResponse.map((item) => PreferencesResponse.fromJson(item)).toList();
        _isLoading = false;
        // Set the current preference based on the current step
        updateCurrentPreference(_currentStep);
        notifyListeners();
      } else {
        _isLoading = false;
        _hasError = true;
        _errorMessage = 'Failed to load preferences: Status code ${response.statusCode}';
        notifyListeners();
        throw Exception(_errorMessage);
      }
    } catch (e) {
      _isLoading = false;
      _hasError = true;
      _errorMessage = 'Failed to load preferences: ${e.toString()}';
      notifyListeners();
      throw Exception(_errorMessage);
    }
  }

  // Update the current preference based on the step
  void updateCurrentPreference(int step) {
    _currentStep = step;
    if (preferencesList != null) {
      currentPreference = preferencesList!.firstWhere(
            (pref) => pref.currentStep == step,
        orElse: () => preferencesList!.first,
      );
    }
    notifyListeners();
  }

  // Move to the next preference
  void nextPreference() {
    if (preferencesList != null && _currentStep < preferencesList!.length) {
      updateCurrentPreference(_currentStep + 1);
    }
  }

  // Move to the previous preference
  void previousPreference() {
    if (_currentStep > 1) {
      updateCurrentPreference(_currentStep - 1);
    }
  }

  // Save selected answer for current question
  void saveSelectedAnswer(String questionId, String selectedOptionKey) {
    selectedAnswers[questionId] = selectedOptionKey;
    notifyListeners();
  }

  // Save all preferences answers to the API
  Future<bool> savePreferencesAnswers() async {
    _isLoading = true;
    _hasError = false;
    _errorMessage = '';
    notifyListeners();

    try {
      final token = await TokenStorage().getToken();

      // Convert selectedAnswers map to list of Answer objects
      List<Answer> answers = selectedAnswers.entries.map((entry) {
        return Answer(
          questionId: entry.key,
          selectedOptionKey: entry.value,
        );
      }).toList();

      final answerRequest = AnswerRequest(answers: answers);

      final response = await http.post(
        Uri.parse('http://78.46.212.253:8080/preferences/answers'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: json.encode(answerRequest.toJson()),
      );

      debugPrint('Response data save answers: ${response.body}');

      if (response.statusCode == 200) {
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _isLoading = false;
        _hasError = true;
        _errorMessage = 'Failed to save answers: Status code ${response.statusCode}';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      _hasError = true;
      _errorMessage = 'Failed to save answers: ${e.toString()}';
      notifyListeners();
      return false;
    }
  }

  // Reset error state
  void resetError() {
    _hasError = false;
    _errorMessage = '';
    notifyListeners();
  }
}