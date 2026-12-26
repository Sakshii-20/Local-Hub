import 'package:material_ui/material_ui.dart';

import '../../app/theme/app_spacing.dart';

/// Stand-in for a screen that a later story will build.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.lg),
          child: Text('Coming in a later story', textAlign: TextAlign.center),
        ),
      ),
    );
  }
}
