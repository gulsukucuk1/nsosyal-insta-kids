import 'package:flutter_test/flutter_test.dart';
import 'package:instakids/main.dart';

void main() {
  testWidgets('InstaKidsApp yükleme testi', (WidgetTester tester) async {
    await tester.pumpWidget(const InstaKidsApp());
    expect(find.text('Giriş / Doğrulama'), findsOneWidget);
  });
}