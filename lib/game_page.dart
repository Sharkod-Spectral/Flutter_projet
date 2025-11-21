import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'game_state.dart';

/// GamePage displays the 2x2 grid and interacts with GameState.
class GamePage extends StatelessWidget {
    const GamePage({super.key});

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(
                title: const Text('Infinite Mode'),
            ),
            body: Consumer<GameState>(
                builder: (context, game, _) {
                    return Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                            children: [
                                _buildStatusHeader(game),
                                const SizedBox(height: 24),
                                _buildGrid(context, game),
                                const SizedBox(height: 24),
                                _buildControlButton(context, game),
                            ],
                        ),
                    );
                },
            ),
        );
    }

    /// Builds the top status area (score + state).
    Widget _buildStatusHeader(GameState game) {
        String statusText;

        if (game.sequence.isEmpty) {
            statusText = 'Press "Start" to begin.';
        } else if (game.isShowingSequence) {
            statusText = 'Watch the sequence.';
        } else if (game.isPlayerTurn) {
            statusText = 'Your turn. Repeat the sequence.';
        } else if (game.isGameOver) {
            statusText = 'Game over. Press "Start" to try again.';
        } else {
            statusText = 'Ready.';
        }

        return Column(
            children: [
                Text(
                    'Score: ${game.score}',
                    style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                    ),
                ),
                const SizedBox(height: 8),
                Text(
                    statusText,
                    textAlign: TextAlign.center,
                ),
            ],
        );
    }

    /// Builds the 2x2 grid of colored tiles.
    Widget _buildGrid(BuildContext context, GameState game) {
        return Expanded(
            child: Center(
                child: AspectRatio(
                    aspectRatio: 1,
                    child: GridView.count(
                        crossAxisCount: 2,
                        mainAxisSpacing: 12,
                        crossAxisSpacing: 12,
                        children: List.generate(4, (index) {
                            return _buildTile(context, game, index);
                        }),
                    ),
                ),
            ),
        );
    }

    /// Builds a single tile in the grid.
    Widget _buildTile(BuildContext context, GameState game, int index) {
        final bool isHighlighted = game.currentHighlight == index;

        // Define base colors for the four tiles.
        final List<Color> baseColors = [
            Colors.green,
            Colors.red,
            Colors.yellow,
            Colors.blue,
        ];

        // Brighten color when highlighted.
        final Color baseColor = baseColors[index % baseColors.length];
        final Color displayColor = isHighlighted
            ? baseColor.withOpacity(0.9)
            : baseColor.withOpacity(0.5);

        return GestureDetector(
            onTap: () async {
                // Only allow tap feedback during the player's turn
                // and when the sequence is not being shown.
                if (!game.isPlayerTurn || game.isShowingSequence) {
                    return;
                }

                // Briefly highlight the tapped tile.
                await game.highlightTileBriefly(index);

                // Then handle the game logic for this tap.
                await game.handlePlayerTap(index);
            },
            child: Container(
                decoration: BoxDecoration(
                    color: displayColor,
                    borderRadius: BorderRadius.circular(16.0),
                    boxShadow: [
                        if (isHighlighted)
                            BoxShadow(
                                color: baseColor.withOpacity(0.7),
                                blurRadius: 12,
                                spreadRadius: 2,
                            ),
                    ],
                ),
            ),
        );
    }

    /// Builds the bottom button to start or restart the game.
    Widget _buildControlButton(BuildContext context, GameState game) {
        final bool canStart = !game.isShowingSequence;

        return SizedBox(
            width: double.infinity,
            child: ElevatedButton(
                onPressed: canStart
                    ? () async {
                        await game.startNewGame();
                    }
                    : null,
                child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.0),
                    child: Text(
                        'Start',
                        style: TextStyle(fontSize: 18),
                    ),
                ),
            ),
        );
    }
}
