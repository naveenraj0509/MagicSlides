class PptRequestModel {
  final String topic;
  final String email;
  final String accessId;
  final String template;
  final String? extraInfoSource;
  final String? language;
  final int? slideCount;
  final bool? aiImages;
  final bool? imageForEachSlide;
  final bool? googleImage;
  final bool? googleText;
  final String? model;
  final String? presentationFor;
  final WatermarkConfig? watermark;

  PptRequestModel({
    required this.topic,
    required this.email,
    required this.accessId,
    required this.template,
    this.extraInfoSource,
    this.language,
    this.slideCount,
    this.aiImages,
    this.imageForEachSlide,
    this.googleImage,
    this.googleText,
    this.model,
    this.presentationFor,
    this.watermark,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> json = {
      'topic': topic,
      'email': email,
      'accessId': accessId,
      'template': template,
    };

    if (extraInfoSource != null && extraInfoSource!.isNotEmpty) {
      json['extraInfoSource'] = extraInfoSource;
    }
    if (language != null) {
      json['language'] = language;
    }
    if (slideCount != null) {
      json['slideCount'] = slideCount;
    }
    if (aiImages != null) {
      json['aiImages'] = aiImages;
    }
    if (imageForEachSlide != null) {
      json['imageForEachSlide'] = imageForEachSlide;
    }
    if (googleImage != null) {
      json['googleImage'] = googleImage;
    }
    if (googleText != null) {
      json['googleText'] = googleText;
    }
    if (model != null) {
      json['model'] = model;
    }
    if (presentationFor != null) {
      json['presentationFor'] = presentationFor;
    }
    if (watermark != null) {
      json['watermark'] = watermark!.toJson();
    }

    return json;
  }
}

class WatermarkConfig {
  final String width;
  final String height;
  final String brandURL;
  final WatermarkPosition position;

  WatermarkConfig({
    required this.width,
    required this.height,
    required this.brandURL,
    required this.position,
  });

  Map<String, dynamic> toJson() {
    return {
      'width': width,
      'height': height,
      'brandURL': brandURL,
      'position': position.value,
    };
  }
}

enum WatermarkPosition {
  topLeft('TopLeft'),
  topRight('TopRight'),
  bottomLeft('BottomLeft'),
  bottomRight('BottomRight');

  final String value;
  const WatermarkPosition(this.value);
}
