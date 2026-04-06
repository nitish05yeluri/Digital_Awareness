import 'package:flutter_test/flutter_test.dart';
import 'package:kisan_mitra/main.dart';

void main() {
  testWidgets('KisanMitraApp smoke test', (WidgetTester tester) async {
    // Basic smoke test — app widget tree should be buildable.
    await tester.pumpWidget(const KisanMitraApp());
    expect(find.byType(KisanMitraApp), findsOneWidget);
  });
}
