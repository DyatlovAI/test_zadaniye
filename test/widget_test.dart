import 'package:flutter_test/flutter_test.dart';
import 'package:registration_form/main.dart';

void main() {
  testWidgets('Registration screen smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const RegistrationApp());
    expect(find.text('Отправить'), findsOneWidget);
    expect(find.text('Личные данные'), findsOneWidget);
    expect(find.text('Водитель'), findsOneWidget);
  });
}
