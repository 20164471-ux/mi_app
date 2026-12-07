import 'package:flutter_test/flutter_test.dart';
import 'package:mi_app/main.dart';

void main() {
  testWidgets('Prueba inicial sistema FTTH Conexiones dunas del sol sac.', (WidgetTester tester) async {
    await tester.pumpWidget(const IngeFibraSurApp());
    expect(find.text('Conexiones dunas del sol sac.'), findsOneWidget);
  });
}