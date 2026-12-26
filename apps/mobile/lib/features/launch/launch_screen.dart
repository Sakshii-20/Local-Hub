import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/router/app_routes.dart';
import '../../app/theme/app_spacing.dart';
import '../../core/constants/app_constants.dart';

/// First screen. Links to the placeholders until sign-in and roles exist.
class LaunchScreen extends StatelessWidget {
  const LaunchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppConstants.appName)),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          Text(
            'Local shops, offers and services',
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.lg),
          FilledButton(
            onPressed: () => context.push(AppRoutes.customerHome),
            child: const Text('Customer home'),
          ),
          const SizedBox(height: AppSpacing.md),
          FilledButton(
            onPressed: () => context.push(AppRoutes.sellerDashboard),
            child: const Text('Shop Owner dashboard'),
          ),
          const SizedBox(height: AppSpacing.md),
          OutlinedButton(
            onPressed: () => context.push(AppRoutes.profile),
            child: const Text('Profile'),
          ),
        ],
      ),
    );
  }
}
