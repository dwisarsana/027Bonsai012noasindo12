import 'dart:convert';

class BonsaiProject {
  final String id;
  final String name;
  final String style;
  final String potStyle;
  final String rockLayout;
  final double mossDensity;
  final String landscapeElement;
  final double naturalBalance;
  final double landscapeDensity;
  final double artisticComplexity;
  final double harmonyScore;
  final DateTime createdAt;

  BonsaiProject({
    required this.id,
    required this.name,
    required this.style,
    required this.potStyle,
    required this.rockLayout,
    required this.mossDensity,
    required this.landscapeElement,
    required this.naturalBalance,
    required this.landscapeDensity,
    required this.artisticComplexity,
    required this.harmonyScore,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'style': style,
      'potStyle': potStyle,
      'rockLayout': rockLayout,
      'mossDensity': mossDensity,
      'landscapeElement': landscapeElement,
      'naturalBalance': naturalBalance,
      'landscapeDensity': landscapeDensity,
      'artisticComplexity': artisticComplexity,
      'harmonyScore': harmonyScore,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory BonsaiProject.fromMap(Map<String, dynamic> map) {
    return BonsaiProject(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      style: map['style'] ?? '',
      potStyle: map['potStyle'] ?? '',
      rockLayout: map['rockLayout'] ?? '',
      mossDensity: map['mossDensity']?.toDouble() ?? 0.0,
      landscapeElement: map['landscapeElement'] ?? '',
      naturalBalance: map['naturalBalance']?.toDouble() ?? 0.0,
      landscapeDensity: map['landscapeDensity']?.toDouble() ?? 0.0,
      artisticComplexity: map['artisticComplexity']?.toDouble() ?? 0.0,
      harmonyScore: map['harmonyScore']?.toDouble() ?? 0.0,
      createdAt: DateTime.parse(map['createdAt']),
    );
  }

  String toJson() => json.encode(toMap());

  factory BonsaiProject.fromJson(String source) => BonsaiProject.fromMap(json.decode(source));
}
