// Backup and restore of favourites, ratings and settings as a block of text.
// The web app keeps data in the browser, so clearing Safari/Chrome data would
// otherwise lose it. Pure functions so they can be tested without storage.
import 'dart:convert';

const backupMarker = 'home-food-menu-backup';

class BackupData {
  final List<String> favourites;
  final Map<String, int> ratings;
  final String overrides;
  final int householdSize;
  final bool marathi;
  final bool reminders;
  const BackupData({
    required this.favourites,
    required this.ratings,
    required this.overrides,
    required this.householdSize,
    required this.marathi,
    required this.reminders,
  });
}

String encodeBackup(BackupData d) => jsonEncode({
      'app': backupMarker,
      'version': 1,
      'favourites': d.favourites,
      'ratings': d.ratings,
      'overrides': d.overrides,
      'household_size': d.householdSize,
      'marathi': d.marathi,
      'reminders': d.reminders,
    });

/// Returns null when the text is not a valid backup.
BackupData? decodeBackup(String text) {
  try {
    final raw = jsonDecode(text.trim());
    if (raw is! Map || raw['app'] != backupMarker || raw['version'] != 1) return null;
    final favs = raw['favourites'];
    final rates = raw['ratings'];
    final size = raw['household_size'];
    if (favs is! List || rates is! Map || size is! num) return null;
    final ratings = <String, int>{};
    for (final e in rates.entries) {
      final v = e.value;
      if (e.key is! String || v is! num || v < 0 || v > 5) return null;
      ratings[e.key as String] = v.toInt();
    }
    return BackupData(
      favourites: [for (final f in favs) if (f is String) f],
      ratings: ratings,
      overrides: raw['overrides'] is String ? raw['overrides'] as String : '',
      householdSize: size.toInt().clamp(1, 12).toInt(),
      marathi: raw['marathi'] == true,
      reminders: raw['reminders'] != false,
    );
  } catch (_) {
    return null;
  }
}
