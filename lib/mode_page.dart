import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'game_state.dart';
import 'models/difficulty.dart';

/// Page used to choose the game mode / difficulty.
class ModePage extends StatelessWidget {
    const ModePage({super.key});

    @override
    Widget build(BuildContext context) {
        final game = context.read<GameState>();

        return Scaffold(
            appBar: AppBar(
                title: const Text('Choose Mode'),
            ),
            body: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        _buildModeButton(
                            context: context,
                            label: 'Easy',
                            onPressed: () {
                                game.setDifficulty(Difficulty.easy);
                                Navigator.pushNamed(context, '/game');
                            },
                        ),
                        const SizedBox(height: 16),
                        _buildModeButton(
                            context: context,
                            label: 'Medium',
                            onPressed: () {
                                game.setDifficulty(Difficulty.medium);
                                Navigator.pushNamed(context, '/game');
                            },
                        ),
                        const SizedBox(height: 16),
                        _buildModeButton(
                            context: context,
                            label: 'Hard',
                            onPressed: () {
                                game.setDifficulty(Difficulty.hard);
                                Navigator.pushNamed(context, '/game');
                            },
                        ),
                    ],
                ),
            ),
        );
    }

    Widget _buildModeButton({
        required BuildContext context,
        required String label,
        required VoidCallback onPressed,
    }) {
        return SizedBox(
            width: double.infinity,
            child: ElevatedButton(
                onPressed: onPressed,
                child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: Text(
                        label,
                        style: const TextStyle(fontSize: 18),
                    ),
                ),
            ),
        );
    }
}
