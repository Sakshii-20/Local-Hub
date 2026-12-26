import 'package:aaspaas/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final title in ['Customer home', 'Shop Owner dashboard', 'Profile']) {
    testWidgets('opens $title and goes back', (tester) async {
      await tester.pumpWidget(const ProviderScope(child: AaspaasApp()));
      await tester.pumpAndSettle();

      await tester.tap(find.text(title));
      await tester.pumpAndSettle();
      expect(find.text('Coming in a later story'), findsOneWidget);

      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Local shops, offers and services'), findsOneWidget);
    });
  }
}
