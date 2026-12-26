import 'package:aaspaas/app/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('app opens on the home screen', (tester) async {
    await tester.pumpWidget(const AaspaasApp());

    expect(find.text('Aaspaas'), findsOneWidget);
    expect(find.text('Local shops, offers and services'), findsOneWidget);
  });
}
