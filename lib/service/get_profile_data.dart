import 'dart:developer';

import 'package:dio/dio.dart';

final dio = Dio();

Future<String?> getProfileData() async {
  try {
    final response = await dio.post(
      'https://maaxusdigitalhub.com/minna/profile',
      data: {'userId': '3'},
    );
    log('Status: ${response.statusCode}');
    log('Data: ${response.data}');
    if (response.statusCode == 200) {
      return response.data['otp'] ?? 'No OTP found in response';
    } else {
      return 'Failed to get OTP: ${response.statusCode}';
    }
  } on DioException catch (e) {
    log('Error: ${e.response?.statusCode} - ${e.message}');
  }
  return null;
}
