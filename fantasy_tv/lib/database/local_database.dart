import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'local_database.g.dart';
part 'tables.dart';

@DriftDatabase(
  tables: [
    LocalProfiles,
    LocalLeagueTypes,
    LocalLeagues,
    LocalLeagueMembers,
    LocalLeagueInvites,
    LocalCandidates,
    LocalRosterEntries,
    LocalPointAwards,
    SyncMetadata,
  ],
)
class LocalDatabase extends _$LocalDatabase {
  LocalDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _openConnection() {
    return driftDatabase(name: 'fantasy_reality_tv');
  }

  Future<void> clearAll() async {
    await transaction(() async {
      await delete(localPointAwards).go();
      await delete(localRosterEntries).go();
      await delete(localCandidates).go();
      await delete(localLeagueInvites).go();
      await delete(localLeagueMembers).go();
      await delete(localLeagues).go();
      await delete(localLeagueTypes).go();
      await delete(localProfiles).go();
      await delete(syncMetadata).go();
    });
  }
}
