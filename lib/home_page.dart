import 'package:flutter/material.dart';

import 'scores_page.dart';

class HomePage extends StatelessWidget {
    const HomePage({super.key});

    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(
                title: const Text('Simon Game'),
                actions: [
                    IconButton(
                        icon: Image.asset(
                            'assets/png-user.png',
                            width: 28,
                            height: 28,
                        ),
                        onPressed: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const ScoresPage(),
                                ),
                            );
                        },
                    ),
                ],
            ),
            body: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                        const Text(
                            'Welcome to Simon',
                            style: TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                            ),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                            'Choose a mode and try to remember the color sequence.\n'
                            'Each difficulty changes the speed and challenge.',
                            textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 32),
                        SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                                onPressed: () {
                                    Navigator.pushNamed(context, '/mode');
                                },
                                child: const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 14.0),
                                    child: Text(
                                        'Choose Mode',
                                        style: TextStyle(fontSize: 18),
                                    ),
                                ),
                            ),
                        ),
                    ],
                ),
            ),
        );
    }
}
