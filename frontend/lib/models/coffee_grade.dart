class CoffeeGrade {
  final String grade;
  final double overallScore;
  final bool isPremium;
  final String beanType;
  final DetailedScores detailedScores;
  final Characteristics characteristics;
  final String timestamp;
  final List<String> recommendations;

  CoffeeGrade({
    required this.grade,
    required this.overallScore,
    required this.isPremium,
    required this.beanType,
    required this.detailedScores,
    required this.characteristics,
    required this.timestamp,
    required this.recommendations,
  });

  factory CoffeeGrade.fromJson(Map<String, dynamic> json) {
    return CoffeeGrade(
      grade: json['grade'] ?? '',
      overallScore: (json['overall_score'] ?? 0).toDouble(),
      isPremium: json['is_premium'] ?? false,
      beanType: json['bean_type'] ?? '',
      detailedScores: DetailedScores.fromJson(json['detailed_scores'] ?? {}),
      characteristics: Characteristics.fromJson(json['characteristics'] ?? {}),
      timestamp: json['timestamp'] ?? '',
      recommendations: List<String>.from(json['recommendations'] ?? []),
    );
  }
}

class DetailedScores {
  final int size;
  final int color;
  final int defects;
  final int aroma;
  final int moisture;

  DetailedScores({
    required this.size,
    required this.color,
    required this.defects,
    required this.aroma,
    required this.moisture,
  });

  factory DetailedScores.fromJson(Map<String, dynamic> json) {
    return DetailedScores(
      size: json['size'] ?? 0,
      color: json['color'] ?? 0,
      defects: json['defects'] ?? 0,
      aroma: json['aroma'] ?? 0,
      moisture: json['moisture'] ?? 0,
    );
  }
}

class Characteristics {
  final String sizeDescription;
  final String colorDescription;
  final String defectDescription;
  final String aromaDescription;
  final String moistureDescription;

  Characteristics({
    required this.sizeDescription,
    required this.colorDescription,
    required this.defectDescription,
    required this.aromaDescription,
    required this.moistureDescription,
  });

  factory Characteristics.fromJson(Map<String, dynamic> json) {
    return Characteristics(
      sizeDescription: json['size_description'] ?? '',
      colorDescription: json['color_description'] ?? '',
      defectDescription: json['defect_description'] ?? '',
      aromaDescription: json['aroma_description'] ?? '',
      moistureDescription: json['moisture_description'] ?? '',
    );
  }
}
