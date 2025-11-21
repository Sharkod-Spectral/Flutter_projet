import 'package:flutter/material.dart';

/// HomePage is the entry point of the app.
/// It will later host settings, difficulty selection and scoreboard.
class HomePage extends StatelessWidget {
    const HomePage({super.key});

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(
                title: const Text('Simon Game'),
            ),
            body: Center(
                child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                            const Text(
                                'Welcome to Simon Infinite Mode',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                ),
                            ),
                            const SizedBox(height: 24),
                            const Text(
                                'Press the button below to start the infinite mode.\n'
                                'Remember the sequence of colors and repeat it.',
                                textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 32),
                            ElevatedButton(
                                onPressed: () {
                                    Navigator.of(context).pushNamed('/game');
                                },
                                child: const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 12.0),
                                    child: Text(
                                        'Play Infinite Mode',
                                        style: TextStyle(fontSize: 18),
                                    ),
                                ),
                            ),
                        ],
                    ),
                ),
            ),
        );
    }
}
