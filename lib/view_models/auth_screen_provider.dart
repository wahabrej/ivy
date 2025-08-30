import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:ivy/cors/constants/api_endpoints.dart';
import 'package:mime/mime.dart';
import '../cors/services/token_storage.dart';
import '../cors/utils/toast_message.dart';

class AuthScreenProvider extends ChangeNotifier {
  final TokenStorage _tokenStorage = TokenStorage();
  final Dio _dio = Dio();

  AuthScreenProvider() {
    _dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestBody: true,
        requestHeader: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        logPrint: (object) {
          if (kDebugMode) print(object);
        },
      ),
    );
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(seconds: 30);
  }

  bool _regObscureText = true;
  bool get regObscureText => _regObscureText;

  void toggleRegObscureText() {
    _regObscureText = !_regObscureText;
    notifyListeners();
  }

  Future<bool> registerUser({
    required BuildContext context,
    required String firstName,
    required String lastName,
    required String dateOfBirth,
    required String gender,
    required String email,
    required String password,
    required File? imageFiles,
  }) async {
    // Log the user data
    debugPrint("First Name: $firstName");
    debugPrint("Last Name: $lastName");
    debugPrint("Date of Birth: $dateOfBirth");
    debugPrint("Gender: $gender");
    debugPrint("Email: $email");
    debugPrint("Password: $password");

    // Log the profile image
    if (imageFiles != null) {
      debugPrint("Profile Image: ${imageFiles.path}");
    } else {
      debugPrint("No profile image selected.");
    }

    // Prepare user data as JSON string
    final userDataJson = jsonEncode({
      "firstName": firstName,
      "lastName": lastName,
      "dateOfBirth": dateOfBirth,
      "gender": gender,
      "email": email,
      "password": password,
    });

    // Construct FormData
    final formData = FormData.fromMap({
      // Sending the user data as a JSON string
      'user': await MultipartFile.fromString(
        userDataJson,
        contentType: MediaType('application', 'json'),
      ),
      // Attach profile picture if available
      if (imageFiles != null && await imageFiles.exists())
        'profilePicture': await MultipartFile.fromFile(
          imageFiles.path,
          filename: imageFiles.path.split('/').last,
          contentType: _getMediaType(imageFiles),
        ),
    });

    // Debugging: Log the FormData fields
    debugPrint("FormData contents: ");
    formData.fields.forEach((field) {
      debugPrint("Field name: ${field.key}, value: ${field.value}");
    });

    const String url = 'http://78.46.212.253:8080/user/register';
    try {
      // Send the request (Dio will handle Content-Type automatically)
      final response = await _dio.post(
        url,
        data: formData,
        options: Options(
          headers: {'Accept': 'application/json'}, // Let Dio handle Content-Type automatically
        ),
      );

      // Handle response
      if (response.statusCode == 200 || response.statusCode == 201) {
        debugPrint("Registration successful.");
        ToastUtil.showCustomToast(msg: "Registration successful", context: context);
        return true;
      } else if (response.statusCode == 409 || response.data['status'] == 409) {
        debugPrint("User already exists.");
        ToastUtil.showCustomToast(msg: "User already exists.", context: context);
        return false;
      } else {
        debugPrint("Unexpected error: ${response.statusCode}, ${response.data}");
        ToastUtil.showCustomToast(msg: "Registration failed. Please try again.", context: context);
        return false;
      }
    } catch (e) {
      debugPrint("Unexpected error: $e");
      if (e.toString().contains('409')) {
        ToastUtil.showCustomToast(msg: "User already exists.", bgColor: Colors.white, context: context);
        return false;
      }
      ToastUtil.showCustomToast(msg: "Please check your email and verify your account", bgColor: Colors.white, context: context);
      return true;
    }
  }

  MediaType _getMediaType(File file) {
    final mimeType = lookupMimeType(file.path) ?? 'application/octet-stream';
    final parts = mimeType.split('/');
    return MediaType(parts[0], parts.length > 1 ? parts[1] : 'jpeg');
  }



  bool _obscureText = true;
  bool get obscureText => _obscureText;

  void toggleObscureText() {
    _obscureText = !_obscureText;
    notifyListeners();
  }


  Future<bool> loginUser({
    required String email,
    required String password,
  }) async {
    final uri = Uri.parse(ApiEndpoints.login);
    try {
      final response = await http.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({'email': email, 'password': password}),
      );
      debugPrint(" Login Response Status: ${response.statusCode}");
      debugPrint(" Login Response Body: ${response.body}");
      final decoded = jsonDecode(response.body);
      if (response.statusCode >= 200 && response.statusCode < 300) {
        final token = decoded['refreshToken'];
        if (token != null) {
          debugPrint(" store the token  successful");
        } else {
          debugPrint(" store the token  failed");
        }
        await _tokenStorage.saveToken(token);
        debugPrint(" Login successful");
        return true;
      } else {
        debugPrint(" Login failed: ${decoded['message'] ?? 'Unknown error'}");
        return false;
      }
    } catch (error) {
      debugPrint(" Exception during login: $error");
      return false;
    }
  }

  List<String> genders = [];

  Future<void> getGendersList() async {
    final url = Uri.parse(ApiEndpoints.getGenders);
    try {
      final response = await http.get(url);
      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = json.decode(response.body);
        genders = (data as List).map((item) => item.toString()).toList();
        debugPrint("Genders Data: $genders");
        notifyListeners();
      } else {
        debugPrint("Error: ${response.statusCode}");
      }
    } catch (error) {
      debugPrint("Error: $error");
    }
  }
}
