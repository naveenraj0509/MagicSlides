import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';
import '../../models/request/ppt_request_model.dart';
import '../../models/response/ppt_response_model.dart';
import '../api/magicslides_api_service.dart';

class PresentationRepository {
  final MagicSlidesApiService _apiService = MagicSlidesApiService();
  final Dio _dio = Dio();

  /// Generate presentation from topic
  Future<PptResponseModel> generatePresentation(PptRequestModel request) async {
    return await _apiService.generatePresentation(request);
  }

  /// Download presentation file from URL and save to device
  Future<String?> downloadPresentation(String fileUrl) async {
    try {
      // Get the downloads directory
      final Directory? directory = await getExternalStorageDirectory();
      if (directory == null) {
        throw Exception('Could not access storage directory');
      }

      // Create a unique filename with timestamp
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName = 'presentation_$timestamp.pptx';
      final filePath = '${directory.path}/$fileName';

      // Download the file
      await _dio.download(
        fileUrl,
        filePath,
        onReceiveProgress: (received, total) {
          // Progress tracking (can be used for UI updates if needed)
        },
      );

      return filePath;
    } catch (e) {
      // Error downloading presentation
      return null;
    }
  }
}
