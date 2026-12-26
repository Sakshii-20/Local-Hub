import 'package:aaspaas/app/app.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app launches on the launch screen', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: AaspaasApp()));
    await tester.pumpAndSettle();

    expect(find.text('Aaspaas'), findsOneWidget);
    expect(find.text('Local shops, offers and services'), findsOneWidget);
  });
}
