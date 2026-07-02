import 'nav_entry_entity.dart';

class SchemeDetailEntity {
  final int schemeCode;
  final String schemeName;
  final List<NavEntryEntity> navHistory;

  const SchemeDetailEntity({
    required this.schemeCode,
    required this.schemeName,
    required this.navHistory,
  });
}
