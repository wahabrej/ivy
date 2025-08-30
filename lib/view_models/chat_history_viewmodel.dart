import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:ivy/cors/constants/api_endpoints.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/conversation/chat_session_response.dart';

class ChatHistoryViewModel extends ChangeNotifier {
  List<ChatSessionResponse> _chatSessions = [];
  bool _isLoading = true;
  String _errorMessage = '';
  String? _selectedChatId;

  List<ChatSessionResponse> get chatSessions => _chatSessions;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  String? get selectedChatId => _selectedChatId;

  ChatHistoryViewModel() {
    _fetchChatHistory();
  }

  Future<void> _fetchChatHistory() async {
    try {
      final token = await _getToken();
      if (token == null) {
        _errorMessage = 'Token is missing';
        _isLoading = false;
        notifyListeners();
        return;
      }

      final response = await http.get(
        Uri.parse('${ApiEndpoints.baseUrl}/chat/sessions'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        _chatSessions = data
            .map((jsonItem) => ChatSessionResponse.fromJson(jsonItem))
            .toList();
        _isLoading = false;
      } else {
        _errorMessage = 'Failed to load chat history';
        _isLoading = false;
      }
    } catch (e) {
      _errorMessage = 'An error occurred: $e';
      _isLoading = false;
    }
    notifyListeners();
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  void selectChat(String chatId) {
    debugPrint('Selected Chat ID: $chatId');
    _selectedChatId = chatId;
    notifyListeners();
  }
}