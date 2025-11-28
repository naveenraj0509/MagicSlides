class ApiConstants {
  static const String baseUrl = 'https://api.magicslides.app';
  static const String pptFromTopicEndpoint = '/public/api/ppt_from_topic';

  static const String accessId = '9afcce56-d88b-4474-ad5c-47004f47987d';
  static const String email = 'naveenraj05091995@gmail.com';

  static const List<String> editableTemplates = [
    'ed-bullet-point1',
    'ed-bullet-point2',
    'ed-bullet-point4',
    'ed-bullet-point5',
    'ed-bullet-point6',
    'ed-bullet-point7',
    'ed-bullet-point9',
    'custom gold 1',
    'custom Dark 1',
    'custom sync 1',
    'custom sync 2',
    'custom sync 3',
    'custom sync 4',
    'custom sync 5',
    'custom sync 6',
    'custom-ed-7',
    'custom-ed-8',
    'custom-ed-9',
    'custom-ed-10',
    'custom-ed-11',
    'custom-ed-12',
    'pitchdeckorignal',
    'pitch-deck-2',
    'pitch-deck-3',
  ];

  static const List<String> defaultTemplates = [
    'bullet-point1',
    'bullet-point2',
    'bullet-point4',
    'bullet-point5',
    'bullet-point6',
    'bullet-point7',
    'bullet-point8',
    'bullet-point9',
    'bullet-point10',
    'custom2',
    'custom3',
    'custom4',
    'custom5',
    'custom6',
    'custom7',
    'custom8',
    'custom9',
    'verticalBulletPoint1',
    'verticalCustom1',
  ];

  static List<String> get availableTemplates => [
    ...defaultTemplates,
    ...editableTemplates,
  ];

  static const String defaultTemplate = 'bullet-point1';
  static const String defaultLanguage = 'en';
  static const int defaultSlideCount = 10;
  static const String defaultModel = 'gpt-4';

  static const List<String> presentationTypes = [
    'student',
    'teacher',
    'business',
    'general',
    'academic',
    'marketing',
    'healthcare professionals',
  ];

  static const List<String> aiModels = ['gpt-4', 'gpt-3.5'];

  static const Map<String, String> languages = {
    'en': 'English',
    'es': 'Spanish',
    'fr': 'French',
    'de': 'German',
    'it': 'Italian',
    'pt': 'Portuguese',
    'zh': 'Chinese',
    'ja': 'Japanese',
    'ko': 'Korean',
  };
}
