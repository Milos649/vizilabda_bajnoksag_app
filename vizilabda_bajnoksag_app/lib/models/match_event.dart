enum MatchEventType {
  goal,
  exclusion,
  timeout,
}

class MatchEvent {
  final int id;
  final int matchId;
  final int? playerId;
  final int teamId;
  final MatchEventType type;
  final int? minute;
  final String? time;
  final String? note;

  const MatchEvent({
    required this.id,
    required this.matchId,
    required this.teamId,
    required this.type,
    this.playerId,
    this.minute,
    this.time,
    this.note,
  });

  factory MatchEvent.fromJson(Map<String, dynamic> json) {
    return MatchEvent(
      id: (json['id'] as num).toInt(),
      matchId: (json['merkozes_id'] as num).toInt(),
      playerId: (json['jatekos_id'] as num?)?.toInt(),
      teamId: (json['csapat_id'] as num).toInt(),
      type: _matchEventTypeFromJson(json['tipus'] as String),
      minute: (json['perc'] as num?)?.toInt(),
      time: json['ido'] as String?,
      note: json['megjegyzes'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'merkozes_id': matchId,
      'jatekos_id': playerId,
      'csapat_id': teamId,
      'tipus': _matchEventTypeToJson(type),
      'perc': minute,
      'ido': time,
      'megjegyzes': note,
    };
  }

  static MatchEventType _matchEventTypeFromJson(String value) {
    switch (value.toLowerCase().trim()) {
      case 'gol':
      case 'goal':
        return MatchEventType.goal;
      case 'kiallitas':
      case 'exclusion':
        return MatchEventType.exclusion;
      case 'idokeres':
      case 'timeout':
        return MatchEventType.timeout;
      default:
        throw ArgumentError('Ismeretlen meccs esemeny tipus: $value');
    }
  }

  static String _matchEventTypeToJson(MatchEventType value) {
    switch (value) {
      case MatchEventType.goal:
        return 'gol';
      case MatchEventType.exclusion:
        return 'kiallitas';
      case MatchEventType.timeout:
        return 'idokeres';
    }
  }
}
