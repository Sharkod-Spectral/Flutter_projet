import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'game_state.dart';

/// GamePage displays the 2x2 grid and interacts with GameState.
class GamePage extends StatelessWidget {
    const GamePage({super.key});

    @override
    Widget build(BuildContext context) {
        return WillPopScope(
            onWillPop: () async {
                final game = context.read<GameState>();

                // Block system back while a game is running
                if (game.isPlayerTurn || game.isShowingSequence) {
                    return false;
                }

                return true;
            },
            child: Scaffold(
                appBar: AppBar(
                    title: const Text('Infinite Mode'),
                    automaticallyImplyLeading: false,
                ),
                body: Consumer<GameState>(
                    builder: (context, game, _) {
                        return Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                                children: [
                                    _buildStatusHeader(game),

                                    // SPEED UP indicator (HARD mode)
                                    if (game.showSpeedUp)
                                        const Padding(
                                            padding: EdgeInsets.only(top: 8),
                                            child: Text(
                                                'SPEED UP !!!',
                                                style: TextStyle(
                                                    color: Colors.red,
                                                    fontSize: 26,
                                                    fontWeight: FontWeight.bold,
                                                ),
                                            ),
                                        ),

                                    const SizedBox(height: 24),
                                    _buildGrid(context, game),
                                    const SizedBox(height: 24),
                                    _buildControls(context, game),
                                ],
                            ),
                        );
                    },
                ),
            ),
        );
    }

    /// Builds the top status area (score + best score + state).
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
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                        Text(
                            'Score: ${game.score}',
                            style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                            ),
                        ),
                        Text(
                            'Best: ${game.bestScore}',
                            style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                            ),
                        ),
                    ],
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

        final List<Color> baseColors = [
            Colors.green,
            Colors.red,
            Colors.yellow,
            Colors.blue,
        ];

        final Color baseColor = baseColors[index];
        final Color displayColor = isHighlighted
            ? baseColor.withOpacity(0.9)
            : baseColor.withOpacity(0.5);

        return GestureDetector(
            onTap: () async {
                if (!game.isPlayerTurn || game.isShowingSequence) {
                    return;
                }

                await game.highlightTileBriefly(index);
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

    /// Builds Start and Back buttons depending on game state.
    Widget _buildControls(BuildContext context, GameState game) {
        final bool isInGame = game.isPlayerTurn || game.isShowingSequence;

        if (isInGame) {
            // Hide controls during the game
            return const SizedBox.shrink();
        }

        return Column(
            children: [
                SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                        onPressed: () async {
                            await game.startNewGame();
                        },
                        child: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 12.0),
                            child: Text(
                                'Start',
                                style: TextStyle(fontSize: 18),
                            ),
                        ),
                    ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                        onPressed: () {
                            Navigator.pop(context);
                        },
                        child: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 12.0),
                            child: Text(
                                'Back',
                                style: TextStyle(fontSize: 18),
                            ),
                        ),
                    ),
                ),
            ],
        );
    }
}
