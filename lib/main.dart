import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'game_state.dart';
import 'home_page.dart';
import 'game_page.dart';
import 'mode_page.dart';

void main() {
    runApp(
        ChangeNotifierProvider(
            create: (_) => GameState()..initLocalStorage(),
            child: const MyApp(),
        ),
    );
}

/// Root widget of the application.
class MyApp extends StatelessWidget {
    const MyApp({super.key});

    @override
    Widget build(BuildContext context) {
        return MaterialApp(
            title: 'Simon Infinite',
            theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
                useMaterial3: true,
            ),
            initialRoute: '/',
            routes: {
                '/': (context) => const HomePage(),
                '/mode': (context) => const ModePage(),
                '/game': (context) => const GamePage(),
            },
        );
    }
}
