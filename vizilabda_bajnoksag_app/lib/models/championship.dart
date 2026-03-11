class Championship {
  final int id;
  final String name;
  final String season;
  final DateTime startDate;
  final DateTime endDate;

  const Championship({
    required this.id,
    required this.name,
    required this.season,
    required this.startDate,
    required this.endDate,
  });

  factory Championship.fromJson(Map<String, dynamic> json) {
    return Championship(
      id: (json['id'] as num).toInt(),
      name: json['nev'] as String,
      season: json['evad'] as String,
      startDate: DateTime.parse(json['kezdes_datum'] as String),
      endDate: DateTime.parse(json['vege_datum'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nev': name,
      'evad': season,
      'kezdes_datum': startDate.toIso8601String(),
      'vege_datum': endDate.toIso8601String(),
    };
  }
}
