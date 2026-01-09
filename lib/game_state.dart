import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'models/difficulty.dart';
import 'models/game_config.dart';

/// GameState is responsible for the game logic of the infinite Simon mode.
class GameState extends ChangeNotifier {
    final Random _random = Random();

    Difficulty _difficulty = Difficulty.medium;

    final List<int> _sequence = [];
    int _currentHighlight = -1;
    bool _isShowingSequence = false;
    bool _isPlayerTurn = false;
    int _playerPosition = 0;
    int _score = 0;

    /// SPEED UP indicator
    bool _showSpeedUp = false;

    /// Best scores per difficulty
    final Map<Difficulty, int> _bestScores = {
        Difficulty.easy: 0,
        Difficulty.medium: 0,
        Difficulty.hard: 0,
    };

    SharedPreferences? _prefs;

    /* ================= GETTERS ================= */

    List<int> get sequence => List.unmodifiable(_sequence);
    int get currentHighlight => _currentHighlight;
    bool get isShowingSequence => _isShowingSequence;
    bool get isPlayerTurn => _isPlayerTurn;
    int get score => _score;
    Difficulty get difficulty => _difficulty;
    int get bestScore => _bestScores[_difficulty] ?? 0;
    bool get showSpeedUp => _showSpeedUp;

    /// Returns best score for a specific difficulty
    int getBestScore(Difficulty difficulty) {
        return _bestScores[difficulty] ?? 0;
    }

    bool get isGameOver =>
        !_isPlayerTurn && _sequence.isNotEmpty && !_isShowingSequence;

    /* ================= INIT ================= */

    Future<void> initLocalStorage() async {
        _prefs = await SharedPreferences.getInstance();

        for (final difficulty in Difficulty.values) {
            _bestScores[difficulty] =
                _prefs?.getInt(_bestScoreKey(difficulty)) ?? 0;
        }

        notifyListeners();
    }

    /* ================= CONFIG ================= */

    void setDifficulty(Difficulty difficulty) {
        _difficulty = difficulty;
        notifyListeners();
    }

    /* ================= GAME FLOW ================= */

    Future<void> startNewGame() async {
        _sequence.clear();
        _playerPosition = 0;
        _currentHighlight = -1;
        _score = 0;
        _showSpeedUp = false;
        _isShowingSequence = false;
        _isPlayerTurn = false;
        notifyListeners();

        await _addStepAndShow();
    }

    Future<void> handlePlayerTap(int colorIndex) async {
        if (!_isPlayerTurn || _isShowingSequence || _sequence.isEmpty) {
            return;
        }

        final int expectedIndex = _sequence[_playerPosition];

        if (colorIndex == expectedIndex) {
            _playerPosition++;

            if (_playerPosition >= _sequence.length) {
                _score++;
                _playerPosition = 0;

                if (_difficulty == Difficulty.hard && _isSpeedUpStep(_score)) {
                    _triggerSpeedUp();
                }

                if (_score > bestScore) {
                    _bestScores[_difficulty] = _score;
                    await _prefs?.setInt(
                        _bestScoreKey(_difficulty),
                        _score,
                    );
                }

                notifyListeners();
                await _addStepAndShow();
            } else {
                notifyListeners();
            }
        } else {
            _isPlayerTurn = false;
            notifyListeners();
        }
    }

    /* ================= SPEED ================= */

    bool _isSpeedUpStep(int score) {
        if (score == 5 || score == 15 || score == 30 || score == 40 || score == 50) {
            return true;
        }

        if (score > 50 && score % 10 == 0) {
            return true;
        }

        return false;
    }

    void _triggerSpeedUp() {
        _showSpeedUp = true;
        notifyListeners();

        Future.delayed(const Duration(seconds: 1), () {
            _showSpeedUp = false;
            notifyListeners();
        });
    }

    /* ================= SEQUENCE ================= */

    Future<void> _addStepAndShow() async {
        _sequence.add(_random.nextInt(4));
        _isShowingSequence = true;
        _isPlayerTurn = false;
        _currentHighlight = -1;
        _playerPosition = 0;
        notifyListeners();

        await _playSequence();

        _isShowingSequence = false;
        _isPlayerTurn = true;
        _currentHighlight = -1;
        notifyListeners();
    }

    GameConfig _currentConfig() {
        if (_difficulty != Difficulty.hard) {
            return GameConfig.base(_difficulty);
        }

        final int normalReduction = _score * 5;
        int bonusReduction = 0;

        if (_score >= 5) bonusReduction += 40;
        if (_score >= 15) bonusReduction += 40;
        if (_score >= 30) bonusReduction += 50;
        if (_score >= 40) bonusReduction += 50;
        if (_score >= 50) bonusReduction += 60;

        if (_score > 50) {
            bonusReduction += ((_score - 50) ~/ 10) * 40;
        }

        const int baseHighlightMs = 480;
        const int basePauseMs = 200;

        final int highlightMs = max(
            150,
            baseHighlightMs - normalReduction - bonusReduction,
        );

        final int pauseMs = max(
            80,
            basePauseMs - (normalReduction ~/ 2) - (bonusReduction ~/ 2),
        );

        return GameConfig(
            highlightDuration: Duration(milliseconds: highlightMs),
            pauseDuration: Duration(milliseconds: pauseMs),
        );
    }

    Future<void> _playSequence() async {
        final config = _currentConfig();

        await Future.delayed(config.pauseDuration);

        for (final int index in _sequence) {
            _currentHighlight = index;
            notifyListeners();
            await Future.delayed(config.highlightDuration);

            _currentHighlight = -1;
            notifyListeners();
            await Future.delayed(config.pauseDuration);
        }
    }

    Future<void> highlightTileBriefly(int index) async {
        _currentHighlight = index;
        notifyListeners();

        await Future.delayed(const Duration(milliseconds: 120));

        _currentHighlight = -1;
        notifyListeners();
    }

    /* ================= STORAGE ================= */

    String _bestScoreKey(Difficulty difficulty) {
        switch (difficulty) {
            case Difficulty.easy:
                return 'best_score_easy';
            case Difficulty.medium:
                return 'best_score_medium';
            case Difficulty.hard:
            default:
                return 'best_score_hard';
        }
    }
}
