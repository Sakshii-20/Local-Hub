import 'package:material_ui/material_ui.dart';

/// Placeholder home screen until the first feature story.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Aaspaas')),
      body: const Center(child: Text('Local shops, offers and services')),
    );
  }
}
