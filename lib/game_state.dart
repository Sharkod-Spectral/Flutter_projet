import 'dart:math';
import 'package:flutter/foundation.dart';

/// GameState is responsible for the game logic of the infinite Simon mode.
/// It does not know anything about the UI.
class GameState extends ChangeNotifier {
    final Random _random = Random();

    /// Sequence of colors (values between 0 and 3).
    final List<int> _sequence = [];

    /// Index of the tile that should currently be highlighted during playback
    /// or during a brief user tap highlight.
    /// -1 means no tile is highlighted.
    int _currentHighlight = -1;

    /// True when the game is currently showing the sequence to the player.
    bool _isShowingSequence = false;

    /// True when the player is allowed to tap tiles.
    bool _isPlayerTurn = false;

    /// Current position in the sequence during player input.
    int _playerPosition = 0;

    /// Current score (number of correctly completed rounds).
    int _score = 0;

    /// Getter for read-only fields used by the UI.
    List<int> get sequence => List.unmodifiable(_sequence);
    int get currentHighlight => _currentHighlight;
    bool get isShowingSequence => _isShowingSequence;
    bool get isPlayerTurn => _isPlayerTurn;
    int get score => _score;
    bool get isGameOver => !_isPlayerTurn && _sequence.isNotEmpty && !_isShowingSequence;

    /// Starts a brand new game in infinite mode.
    Future<void> startNewGame() async {
        _sequence.clear();
        _playerPosition = 0;
        _currentHighlight = -1;
        _score = 0;
        _isShowingSequence = false;
        _isPlayerTurn = false;
        notifyListeners();

        await _addStepAndShow();
    }

    /// Handles a tap on a tile by the player.
    Future<void> handlePlayerTap(int colorIndex) async {
        if (!_isPlayerTurn || _isShowingSequence || _sequence.isEmpty) {
            return;
        }

        final int expectedIndex = _sequence[_playerPosition];

        if (colorIndex == expectedIndex) {
            // Correct tile
            _playerPosition++;

            if (_playerPosition >= _sequence.length) {
                // Player successfully completed the whole sequence
                _score++;
                _playerPosition = 0;
                notifyListeners();

                // Add a new step and show the extended sequence
                await _addStepAndShow();
            } else {
                // Still in the middle of the sequence, just notify UI
                notifyListeners();
            }
        } else {
            // Wrong tile -> game over
            _isPlayerTurn = false;
            notifyListeners();
        }
    }

    /// Adds one random color to the sequence and plays the whole sequence.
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

    /// Plays the current sequence by highlighting tiles one after another.
    Future<void> _playSequence() async {
        // Delay before starting to show the sequence
        await Future.delayed(const Duration(milliseconds: 500));

        for (final int index in _sequence) {
            // Highlight the current tile
            _currentHighlight = index;
            notifyListeners();
            await Future.delayed(const Duration(milliseconds: 500));

            // Turn off highlight
            _currentHighlight = -1;
            notifyListeners();
            await Future.delayed(const Duration(milliseconds: 200));
        }
    }

    /// Briefly highlights the given tile to provide visual feedback
    /// when the player taps a tile.
    Future<void> highlightTileBriefly(int index) async {
        _currentHighlight = index;
        notifyListeners();

        await Future.delayed(const Duration(milliseconds: 150));

        _currentHighlight = -1;
        notifyListeners();
    }
}
