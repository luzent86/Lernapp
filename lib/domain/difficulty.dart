/// Regelbasierte Schwierigkeitsanpassung pro Fähigkeit.
///
/// Stufen 1 bis [maxLevel]. Startstufe hängt vom Alter ab (3 → 1, 4 → 2, 5 → 3).
/// Nach [upAfterCleanSuccesses] fehlerfreien Aufgaben in Folge geht es eine
/// Stufe hoch, nach [downAfterStruggles] schwierigen Aufgaben in Folge eine
/// Stufe runter. Keine Zeitmessung.
class SkillDifficulty {
  SkillDifficulty({
    required int ageYears,
    this.maxLevel = 5,
    this.upAfterCleanSuccesses = 3,
    this.downAfterStruggles = 2,
    int? level,
    int cleanStreak = 0,
    int struggleStreak = 0,
  })  : level = (level ?? startLevelForAge(ageYears)).clamp(1, maxLevel),
        _cleanStreak = cleanStreak, // ignore: prefer_initializing_formals
        _struggleStreak = struggleStreak; // ignore: prefer_initializing_formals

  static int startLevelForAge(int ageYears) {
    if (ageYears <= 3) return 1;
    if (ageYears == 4) return 2;
    return 3;
  }

  final int maxLevel;
  final int upAfterCleanSuccesses;
  final int downAfterStruggles;

  int level;
  int _cleanStreak;
  int _struggleStreak;

  int get cleanStreak => _cleanStreak;
  int get struggleStreak => _struggleStreak;

  /// [clean]: ohne Fehlversuch gelöst. [struggled]: Hilfe nötig oder nicht bewältigt.
  /// Alles dazwischen (gelöst mit Hinweis) lässt die Stufe unverändert.
  void record({required bool clean, required bool struggled}) {
    if (clean) {
      _cleanStreak++;
      _struggleStreak = 0;
      if (_cleanStreak >= upAfterCleanSuccesses && level < maxLevel) {
        level++;
        _cleanStreak = 0;
      }
    } else if (struggled) {
      _struggleStreak++;
      _cleanStreak = 0;
      if (_struggleStreak >= downAfterStruggles && level > 1) {
        level--;
        _struggleStreak = 0;
      }
    } else {
      _cleanStreak = 0;
      _struggleStreak = 0;
    }
  }
}
