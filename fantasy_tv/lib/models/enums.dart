enum LeaguePhase {
  preparation,
  draft,
  playing;

  String get value => name;

  static LeaguePhase fromValue(String value) {
    return LeaguePhase.values.firstWhere(
      (phase) => phase.name == value,
      orElse: () => LeaguePhase.preparation,
    );
  }
}

enum InviteStatus {
  pending,
  accepted,
  denied;

  String get value => name;

  static InviteStatus fromValue(String value) {
    return InviteStatus.values.firstWhere(
      (status) => status.name == value,
      orElse: () => InviteStatus.pending,
    );
  }
}
