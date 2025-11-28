import 'package:flutter/foundation.dart';
import '../models/request/ppt_request_model.dart';
import '../services/api/api_constants.dart';
import '../services/repositories/presentation_repository.dart';

enum TemplateType { defaultTemplate, editableTemplate }

class PresentationViewModel extends ChangeNotifier {
  final PresentationRepository _repository = PresentationRepository();

  // State
  String _topic = '';
  TemplateType _templateType = TemplateType.defaultTemplate;
  bool _isLoading = false;
  String? _error;
  String? _generatedFileUrl;
  String? _localFilePath;
  double _downloadProgress = 0.0;

  // Advanced options (for editable template)
  int _slideCount = ApiConstants.defaultSlideCount;
  String _language = ApiConstants.defaultLanguage;
  String _selectedTemplate = ApiConstants.defaultTemplate;
  bool _aiImages = false;
  bool _imageOnEachSlide = false;
  bool _googleImages = false;
  bool _googleText = false;
  String _model = ApiConstants.defaultModel;
  String _presentationFor = 'general';

  // Watermark options
  int? _watermarkWidth;
  int? _watermarkHeight;
  String? _brandUrl;
  String? _watermarkPosition;

  // Getters
  String get topic => _topic;
  TemplateType get templateType => _templateType;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get generatedFileUrl => _generatedFileUrl;
  String? get localFilePath => _localFilePath;
  double get downloadProgress => _downloadProgress;

  int get slideCount => _slideCount;
  String get language => _language;
  String get selectedTemplate => _selectedTemplate;
  bool get aiImages => _aiImages;
  bool get imageOnEachSlide => _imageOnEachSlide;
  bool get googleImages => _googleImages;
  bool get googleText => _googleText;
  String get model => _model;
  String get presentationFor => _presentationFor;

  int? get watermarkWidth => _watermarkWidth;
  int? get watermarkHeight => _watermarkHeight;
  String? get brandUrl => _brandUrl;
  String? get watermarkPosition => _watermarkPosition;

  bool get isEditableTemplate => _templateType == TemplateType.editableTemplate;

  // Setters
  void setTopic(String value) {
    _topic = value;
    notifyListeners();
  }

  void setTemplateType(TemplateType type) {
    _templateType = type;
    notifyListeners();
  }

  void setSlideCount(int value) {
    _slideCount = value;
    notifyListeners();
  }

  void setLanguage(String value) {
    _language = value;
    notifyListeners();
  }

  void setSelectedTemplate(String value) {
    _selectedTemplate = value;
    notifyListeners();
  }

  void setAiImages(bool value) {
    _aiImages = value;
    notifyListeners();
  }

  void setImageOnEachSlide(bool value) {
    _imageOnEachSlide = value;
    notifyListeners();
  }

  void setGoogleImages(bool value) {
    _googleImages = value;
    notifyListeners();
  }

  void setGoogleText(bool value) {
    _googleText = value;
    notifyListeners();
  }

  void setModel(String value) {
    _model = value;
    notifyListeners();
  }

  void setPresentationFor(String value) {
    _presentationFor = value;
    notifyListeners();
  }

  void setWatermarkWidth(int? value) {
    _watermarkWidth = value;
    notifyListeners();
  }

  void setWatermarkHeight(int? value) {
    _watermarkHeight = value;
    notifyListeners();
  }

  void setBrandUrl(String? value) {
    _brandUrl = value;
    notifyListeners();
  }

  void setWatermarkPosition(String? value) {
    _watermarkPosition = value;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  /// Validate input before generating
  String? validateInput() {
    if (_topic.trim().isEmpty) {
      return 'Please enter a topic';
    }
    return null;
  }

  Future<bool> generatePresentation(String userEmail) async {
    final validationError = validateInput();
    if (validationError != null) {
      _error = validationError;
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _error = null;
    _generatedFileUrl = null;
    _localFilePath = null;
    notifyListeners();

    try {
      // Build watermark config if provided
      WatermarkConfig? watermarkConfig;
      if (_watermarkWidth != null &&
          _watermarkHeight != null &&
          _brandUrl != null &&
          _watermarkPosition != null) {
        watermarkConfig = WatermarkConfig(
          width: _watermarkWidth.toString(),
          height: _watermarkHeight.toString(),
          brandURL: _brandUrl!,
          position: _parseWatermarkPosition(_watermarkPosition!),
        );
      }

      final request = PptRequestModel(
        topic: _topic.trim(),
        email: userEmail,
        accessId: ApiConstants.accessId,
        template: _templateType == TemplateType.defaultTemplate
            ? ApiConstants.defaultTemplate
            : _selectedTemplate,
        slideCount: _templateType == TemplateType.editableTemplate
            ? _slideCount
            : null,
        language: _templateType == TemplateType.editableTemplate
            ? _language
            : null,
        aiImages: _templateType == TemplateType.editableTemplate
            ? _aiImages
            : null,
        imageForEachSlide: _templateType == TemplateType.editableTemplate
            ? _imageOnEachSlide
            : null,
        googleImage: _templateType == TemplateType.editableTemplate
            ? _googleImages
            : null,
        googleText: _templateType == TemplateType.editableTemplate
            ? _googleText
            : null,
        model: _templateType == TemplateType.editableTemplate ? _model : null,
        presentationFor: _templateType == TemplateType.editableTemplate
            ? _presentationFor
            : null,
        watermark: watermarkConfig,
      );

      final response = await _repository.generatePresentation(request);

      if (response.hasError) {
        _error = response.errorMessage;
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _generatedFileUrl = response.url;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'An unexpected error occurred: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Parse watermark position string to enum
  WatermarkPosition _parseWatermarkPosition(String position) {
    switch (position.toLowerCase()) {
      case 'topleft':
        return WatermarkPosition.topLeft;
      case 'topright':
        return WatermarkPosition.topRight;
      case 'bottomleft':
        return WatermarkPosition.bottomLeft;
      case 'bottomright':
        return WatermarkPosition.bottomRight;
      default:
        return WatermarkPosition.bottomRight;
    }
  }

  /// Download presentation to device
  Future<bool> downloadPresentation() async {
    if (_generatedFileUrl == null) {
      _error = 'No presentation to download';
      notifyListeners();
      return false;
    }

    _isLoading = true;
    _error = null;
    _downloadProgress = 0.0;
    notifyListeners();

    try {
      final filePath = await _repository.downloadPresentation(
        _generatedFileUrl!,
      );

      if (filePath == null) {
        _error = 'Failed to download presentation';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _localFilePath = filePath;
      _downloadProgress = 1.0;
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Download failed: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Reset all state
  void reset() {
    _topic = '';
    _templateType = TemplateType.defaultTemplate;
    _isLoading = false;
    _error = null;
    _generatedFileUrl = null;
    _localFilePath = null;
    _downloadProgress = 0.0;

    // Reset advanced options
    _slideCount = ApiConstants.defaultSlideCount;
    _language = ApiConstants.defaultLanguage;
    _selectedTemplate = ApiConstants.defaultTemplate;
    _aiImages = false;
    _imageOnEachSlide = false;
    _googleImages = false;
    _googleText = false;
    _model = ApiConstants.defaultModel;
    _presentationFor = 'general';

    // Reset watermark options
    _watermarkWidth = null;
    _watermarkHeight = null;
    _brandUrl = null;
    _watermarkPosition = null;

    notifyListeners();
  }
}
