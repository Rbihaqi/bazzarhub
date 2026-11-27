import 'package:flutter_test/flutter_test.dart';

import 'package:bazzarhub/app/app.dart';

void main() {
  testWidgets('BazaarHub menampilkan halaman Splash Screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BazaarHubApp());

    expect(find.text('BazaarHub'), findsOneWidget);
    expect(find.text('Mulai'), findsOneWidget);
  });
}
