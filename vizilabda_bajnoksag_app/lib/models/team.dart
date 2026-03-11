class Team {
  final int id;
  final int championshipId;
  final String name;
  final String? logoUrl;
  final String? city;

  const Team({
    required this.id,
    required this.championshipId,
    required this.name,
    this.logoUrl,
    this.city,
  });

  factory Team.fromJson(Map<String, dynamic> json) {
    return Team(
      id: (json['id'] as num).toInt(),
      championshipId: (json['bajnoksag_id'] as num).toInt(),
      name: json['nev'] as String,
      logoUrl: json['logo_url'] as String?,
      city: json['varos'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bajnoksag_id': championshipId,
      'nev': name,
      'logo_url': logoUrl,
      'varos': city,
    };
  }
}
