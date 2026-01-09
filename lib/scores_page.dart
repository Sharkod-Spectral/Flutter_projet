import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'game_state.dart';
import 'models/difficulty.dart';

/// Displays best scores for each difficulty.
class ScoresPage extends StatelessWidget {
    const ScoresPage({super.key});

    @override
    Widget build(BuildContext context) {
        final game = context.watch<GameState>();

        return Scaffold(
            appBar: AppBar(
                title: const Text('Your Scores'),
            ),
            body: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                    children: [
                        _buildScoreTile('Easy', game.getBestScore(Difficulty.easy)),
                        _buildScoreTile('Medium', game.getBestScore(Difficulty.medium)),
                        _buildScoreTile('Hard', game.getBestScore(Difficulty.hard)),
                    ],
                ),
            ),
        );
    }

    Widget _buildScoreTile(String label, int score) {
        return Card(
            child: ListTile(
                title: Text(label),
                trailing: Text(
                    score.toString(),
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                    ),
                ),
            ),
        );
    }
}
