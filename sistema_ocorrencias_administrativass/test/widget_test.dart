import 'package:flutter_test/flutter_test.dart';
import 'package:sistema_ocorrencias_administrativas/main.dart';

void main() {
  testWidgets('abre a tela de login', (WidgetTester tester) async {
    await tester.pumpWidget(const ControleOcorrenciasApp());

    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Entrar'), findsOneWidget);
  });
}
