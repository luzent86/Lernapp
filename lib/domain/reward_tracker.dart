import 'round_config.dart';

/// Belohnungsfortschritt. Bewusst getrennt von der Lernstatistik:
/// Nichts hier löscht oder verändert Lernhistorie.
class RewardTracker {
  RewardTracker({
    this.config = const RoundConfig(),
    this.progress = 0,
    this.availableRewards = 0,
  });

  final RoundConfig config;

  /// Erfolgreiche Runden seit der letzten Freischaltung (0 bis roundsPerReward-1).
  int progress;

  /// Freigeschaltete, noch nicht eingelöste Videobelohnungen.
  int availableRewards;

  bool get hasReward => availableRewards > 0;

  /// Eine erfolgreiche Runde zählen. Gibt true zurück, wenn dadurch ein
  /// Video freigeschaltet wurde.
  bool recordSuccessfulRound() {
    progress++;
    if (progress >= config.roundsPerReward) {
      progress = 0;
      availableRewards++;
      return true;
    }
    return false;
  }

  /// Eine Belohnung einlösen (Video wurde abgespielt).
  void redeem() {
    if (availableRewards <= 0) {
      throw StateError('Keine Belohnung verfügbar.');
    }
    availableRewards--;
  }
}
