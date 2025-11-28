class PptResponseModel {
  final bool success;
  final String? message;
  final String? url;
  final String? error;
  final Map<String, dynamic>? data;

  PptResponseModel({
    required this.success,
    this.message,
    this.url,
    this.error,
    this.data,
  });

  factory PptResponseModel.fromJson(Map<String, dynamic> jsonData) {
    final bool success = jsonData['success'] as bool? ?? false;
    String? extractedUrl;
    String? errorMsg;

    if (jsonData['data'] != null && jsonData['data'] is Map) {
      final dataMap = jsonData['data'] as Map<String, dynamic>;
      extractedUrl = dataMap['url'] as String?;

      if (dataMap['message'] != null && dataMap['message'] is String) {
        final dataMessage = dataMap['message'] as String;
        if (extractedUrl == null && dataMessage.isNotEmpty) {
          errorMsg = dataMessage;
        }
      }
    }

    extractedUrl ??= jsonData['url'] as String?;

    if (jsonData['error'] is String) {
      errorMsg ??= jsonData['error'] as String;
    } else if (jsonData['error'] is Map) {
      final errorMap = jsonData['error'] as Map<String, dynamic>;
      errorMsg ??= errorMap['message'] as String?;
    }

    return PptResponseModel(
      success: success && extractedUrl != null,
      message: jsonData['message'] as String?,
      url: extractedUrl,
      error: errorMsg,
      data: jsonData['data'] as Map<String, dynamic>?,
    );
  }

  factory PptResponseModel.error(String errorMessage) {
    return PptResponseModel(success: false, error: errorMessage);
  }

  bool get hasError => !success || error != null || url == null || url!.isEmpty;

  String get errorMessage => error ?? message ?? 'An unknown error occurred';

  @override
  String toString() {
    return 'PptResponseModel(success: $success, message: $message, url: $url, error: $error)';
  }
}
