import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../models/request/ppt_request_model.dart';
import '../../models/response/ppt_response_model.dart';
import 'api_constants.dart';

class MagicSlidesApiService {
  static const Duration _timeout = Duration(seconds: 60);

  Future<PptResponseModel> generatePresentation(PptRequestModel request) async {
    try {
      final url = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.pptFromTopicEndpoint}',
      );

      final response = await http
          .post(
            url,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(request.toJson()),
          )
          .timeout(_timeout);

      if (response.statusCode == 200 || response.statusCode == 201) {
        final jsonData = jsonDecode(response.body) as Map<String, dynamic>;
        return PptResponseModel.fromJson(jsonData);
      } else {
        try {
          final jsonData = jsonDecode(response.body) as Map<String, dynamic>;
          return PptResponseModel.fromJson(jsonData);
        } catch (e) {
          return PptResponseModel.error(
            'Server error (${response.statusCode}): ${response.body}',
          );
        }
      }
    } on http.ClientException catch (e) {
      return PptResponseModel.error('Network error: ${e.message}');
    } on FormatException catch (e) {
      return PptResponseModel.error('Invalid response format: ${e.message}');
    } catch (e) {
      if (e.toString().contains('TimeoutException')) {
        return PptResponseModel.error(
          'Request timeout. Please check your internet connection and try again.',
        );
      }
      return PptResponseModel.error('Unexpected error: ${e.toString()}');
    }
  }
}
