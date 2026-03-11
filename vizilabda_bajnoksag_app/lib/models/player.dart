class Player {
  final int id;
  final int teamId;
  final String name;
  final int jerseyNumber;
  final String? position;

  const Player({
    required this.id,
    required this.teamId,
    required this.name,
    required this.jerseyNumber,
    this.position,
  });

  factory Player.fromJson(Map<String, dynamic> json) {
    return Player(
      id: (json['id'] as num).toInt(),
      teamId: (json['csapat_id'] as num).toInt(),
      name: json['nev'] as String,
      jerseyNumber: (json['mezszam'] as num).toInt(),
      position: json['poszt'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'csapat_id': teamId,
      'nev': name,
      'mezszam': jerseyNumber,
      'poszt': position,
    };
  }
}
