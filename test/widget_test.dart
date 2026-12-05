import 'package:flutter_test/flutter_test.dart';
import 'package:centro_reciclagem/main.dart';

void main() {
  testWidgets('Exibe titulo e registro inicial na tela', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Centro de Reciclagem'), findsOneWidget);
    expect(find.text('Papel'), findsOneWidget);
  });
}
