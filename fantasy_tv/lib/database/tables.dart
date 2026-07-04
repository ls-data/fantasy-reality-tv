part of 'local_database.dart';

class LocalProfiles extends Table {
  TextColumn get id => text()();
  TextColumn get email => text()();
  TextColumn get displayName => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class LocalLeagueTypes extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get slug => text()();
  TextColumn get description => text().nullable()();
  IntColumn get showCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class LocalLeagues extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get logoUrl => text().nullable()();
  TextColumn get leagueTypeId => text()();
  TextColumn get ownerId => text()();
  TextColumn get phase => text().withDefault(const Constant('preparation'))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class LocalLeagueMembers extends Table {
  TextColumn get id => text()();
  TextColumn get leagueId => text()();
  TextColumn get playerId => text()();
  IntColumn get totalPoints => integer().withDefault(const Constant(0))();
  DateTimeColumn get joinedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class LocalLeagueInvites extends Table {
  TextColumn get id => text()();
  TextColumn get leagueId => text()();
  TextColumn get inviterId => text()();
  TextColumn get inviteeId => text()();
  TextColumn get status => text().withDefault(const Constant('pending'))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class LocalCandidates extends Table {
  TextColumn get id => text()();
  TextColumn get leagueTypeId => text()();
  TextColumn get name => text()();
  TextColumn get pictureUrl => text().nullable()();
  IntColumn get points => integer().withDefault(const Constant(0))();
  BoolColumn get eliminated => boolean().withDefault(const Constant(false))();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class LocalRosterEntries extends Table {
  TextColumn get id => text()();
  TextColumn get leagueId => text()();
  TextColumn get playerId => text()();
  TextColumn get candidateId => text()();
  DateTimeColumn get draftedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class LocalPointAwards extends Table {
  TextColumn get id => text()();
  TextColumn get leagueId => text()();
  TextColumn get candidateId => text()();
  IntColumn get points => integer()();
  TextColumn get awardedBy => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class SyncMetadata extends Table {
  TextColumn get tableName => text()();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {tableName};
}
