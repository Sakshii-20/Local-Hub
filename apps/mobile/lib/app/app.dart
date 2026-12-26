import 'package:material_ui/material_ui.dart';

import '../features/home/home_screen.dart';

/// Root widget, shared by customers and shop owners.
class AaspaasApp extends StatelessWidget {
  const AaspaasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aaspaas',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.teal)),
      home: const HomeScreen(),
    );
  }
}
