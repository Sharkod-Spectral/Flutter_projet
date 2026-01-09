import 'difficulty.dart';

/// Configuration values depending on difficulty.
class GameConfig {
    final Duration highlightDuration;
    final Duration pauseDuration;

    const GameConfig({
        required this.highlightDuration,
        required this.pauseDuration,
    });

    /// Returns the base configuration for a given difficulty.
    static GameConfig base(Difficulty difficulty) {
        switch (difficulty) {
            case Difficulty.easy:
                return const GameConfig(
                    highlightDuration: Duration(milliseconds: 700),
                    pauseDuration: Duration(milliseconds: 350),
                );
            case Difficulty.hard:
                return const GameConfig(
                    highlightDuration: Duration(milliseconds: 500),
                    pauseDuration: Duration(milliseconds: 200),
                );
            case Difficulty.medium:
            default:
                return const GameConfig(
                    highlightDuration: Duration(milliseconds: 600),
                    pauseDuration: Duration(milliseconds: 250),
                );
        }
    }
}
