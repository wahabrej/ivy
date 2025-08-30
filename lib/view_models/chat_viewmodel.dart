import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ivy/models/conversation/chat_message.dart';
import 'package:ivy/models/conversation/chat_history_response.dart';

class ChatViewModel extends ChangeNotifier {
  List<ChatHistoryResponse> _messages = [];
  bool _isLoading = true;
  String _errorMessage = '';
  final TextEditingController _messageController = TextEditingController();

  List<ChatHistoryResponse> get messages => _messages;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  TextEditingController get messageController => _messageController;

  ChatViewModel();

  Future<void> fetchChatHistory(String chatId) async {
    try {
      debugPrint('Selected Chat ID: $chatId');

      if (chatId.isEmpty) {
        _errorMessage = 'No chat selected';
        _isLoading = false;
        notifyListeners();
        return;
      }

      final token = await _getToken();
      if (token == null) {
        _errorMessage = 'Token is missing';
        _isLoading = false;
        notifyListeners();
        return;
      }

      final response = await http.get(
        Uri.parse('http://78.46.212.253:8080/chat/$chatId/history'),
        headers: {
          'Authorization': 'Bearer $token',
        },
      );

      debugPrint('Response body: ${response.body}');

      if (response.statusCode == 200) {
        debugPrint('Response body: ${response.body}');
        final List<dynamic> data = json.decode(response.body);
        _messages = data.map((jsonItem) {
          final chatResponse = ChatHistoryResponse.fromJson(jsonItem);
          return ChatHistoryResponse(
            sender: chatResponse.sender?.toLowerCase() == 'user' ? 'user' : 'bot',
            messageText: chatResponse.messageText ?? 'No message content',
            timestamp: chatResponse.timestamp ?? DateTime.now().toIso8601String(),
            fullResponse: chatResponse.fullResponse,
          );
        }).toList();
        _isLoading = false;
        notifyListeners();
      } else {
        _errorMessage = '';
        _isLoading = false;
      }
    } catch (e) {
      _errorMessage = 'An error occurred: $e';
      _isLoading = false;
    }
    notifyListeners();
  }

  Future<void> sendMessage(String chatId, String message) async {
    try {
      if (chatId.isEmpty) {
        _errorMessage = 'No chat selected';
        notifyListeners();
        return;
      }

      if (message.trim().isEmpty) {
        _errorMessage = 'Message cannot be empty';
        notifyListeners();
        return;
      }

      final token = await _getToken();
      if (token == null) {
        _errorMessage = 'Token is missing';
        notifyListeners();
        return;
      }

      final response = await http.post(
        Uri.parse('http://78.46.212.253:8080/chat/message'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: json.encode({
          'message': message,
          'chatId': chatId,
          'userGeoInfo': {
            'latitude': 53.551086,
            'longitude': 9.993682,
          },
          'previousSearchDTO': {
            'searchType': 'CINEMA',
            'restaurantSearchDTO': null,
            'eventSearchDTO': null,
            'cinemaSearchDTO': {
              'district': 'Hamburg',
              'closeBy': false,
              'screeningDateTimeFrom': null,
              'screeningDateTimeTo': null,
              'title': null,
              'genres': [],
              'actors': [],
              'minFsk': null,
              'maxFsk': null,
              'cinemaNames': [],
            },
          },
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _messages.add(ChatHistoryResponse(
          messageText: message,
          sender: 'user',
          timestamp: DateTime.now().toIso8601String(),
        ));
        if (data['reply'] != null) {
          _messages.add(ChatHistoryResponse(
            messageText: data['reply'],
            sender: 'bot',
            timestamp: DateTime.now().toIso8601String(),
            fullResponse: FullResponse.fromJson(data),
          ));
        }
        _errorMessage = '';
        _messageController.clear();
      } else {
        _errorMessage = 'Failed to send message';
      }
    } catch (e) {
      _errorMessage = 'An error occurred: $e';
    }
    notifyListeners();
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void clearMessages() {
    messages.clear();
    notifyListeners(); // Notify the UI to rebuild
  }
}