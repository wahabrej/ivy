import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:ivy/cors/constants/api_endpoints.dart';
import 'package:http/http.dart' as http;
import '../cors/services/token_storage.dart';
import '../models/voting_all_model.dart';
import '../models/voting_detail_model.dart';

class VotingAllProvider extends ChangeNotifier {
  List<VotingAllModel> _votingList = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<VotingAllModel> get votingList => _votingList;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> getVotingAll() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final url = Uri.parse(ApiEndpoints.votingAll);
    try {
      final token = await TokenStorage().getToken();
      final response = await http.get(
        url,
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final List<dynamic> data = jsonDecode(response.body);
        _votingList =
            data.map((json) => VotingAllModel.fromJson(json)).toList();
      } else {
        _errorMessage = 'Failed to load voting data: ${response.statusCode}';
      }
    } catch (error) {
      _errorMessage = 'Error: $error';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  VotingDetailModel? _votingDetailModel;
  VotingDetailModel? get votingDetailModel => _votingDetailModel;

  Future<void> getVotingDetail(String id) async {
    final url = Uri.parse(ApiEndpoints.votingDetail(id));

    try {
      final token = await TokenStorage().getToken();
      final response = await http.get(
        url,
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);
        _votingDetailModel = VotingDetailModel.fromJson(data);
        debugPrint("The voding detail data is ${_votingDetailModel?.title}");
        notifyListeners();
      }
    } catch (error) {
      debugPrint("The error is $error");
    }
  }
}
