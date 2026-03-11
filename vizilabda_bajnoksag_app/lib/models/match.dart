enum MatchStatus {
  upcoming,
  inProgress,
  finished,
}

class Match {
  final int id;
  final int championshipId;
  final int homeTeamId;
  final int awayTeamId;
  final DateTime dateTime;
  final String venue;
  final MatchStatus status;
  final int homeGoals;
  final int awayGoals;

  const Match({
    required this.id,
    required this.championshipId,
    required this.homeTeamId,
    required this.awayTeamId,
    required this.dateTime,
    required this.venue,
    required this.status,
    required this.homeGoals,
    required this.awayGoals,
  });

  factory Match.fromJson(Map<String, dynamic> json) {
    return Match(
      id: (json['id'] as num).toInt(),
      championshipId: (json['bajnoksag_id'] as num).toInt(),
      homeTeamId: (json['hazai_csapat_id'] as num).toInt(),
      awayTeamId: (json['vendeg_csapat_id'] as num).toInt(),
      dateTime: DateTime.parse(json['datum_ido'] as String),
      venue: json['helyszin'] as String,
      status: _matchStatusFromJson(json['allapot'] as String),
      homeGoals: (json['hazai_golok'] as num).toInt(),
      awayGoals: (json['vendeg_golok'] as num).toInt(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bajnoksag_id': championshipId,
      'hazai_csapat_id': homeTeamId,
      'vendeg_csapat_id': awayTeamId,
      'datum_ido': dateTime.toIso8601String(),
      'helyszin': venue,
      'allapot': _matchStatusToJson(status),
      'hazai_golok': homeGoals,
      'vendeg_golok': awayGoals,
    };
  }

  static MatchStatus _matchStatusFromJson(String value) {
    switch (value.toLowerCase().trim()) {
      case 'kozelgo':
      case 'upcoming':
        return MatchStatus.upcoming;
      case 'folyamatban':
      case 'in_progress':
      case 'inprogress':
        return MatchStatus.inProgress;
      case 'befejezett':
      case 'finished':
        return MatchStatus.finished;
      default:
        throw ArgumentError('Ismeretlen meccs allapot: $value');
    }
  }

  static String _matchStatusToJson(MatchStatus value) {
    switch (value) {
      case MatchStatus.upcoming:
        return 'kozelgo';
      case MatchStatus.inProgress:
        return 'folyamatban';
      case MatchStatus.finished:
        return 'befejezett';
    }
  }
}
