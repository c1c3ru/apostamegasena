import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gerador_de_apostas/app/app_module.dart';
import 'package:gerador_de_apostas/app/app_widget.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets(
    'valor de bolão com separador de milhar (ex: 1.500,00) é interpretado '
    'corretamente, sem cair no erro de "valor inválido"',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      PackageInfo.setMockInitialValues(
        appName: 'Gerador de Números',
        packageName: 'com.c1c3ru.apostamegasena',
        version: '1.0.0',
        buildNumber: '4',
        buildSignature: '',
      );
      await tester
          .pumpWidget(ModularApp(module: AppModule(), child: const AppWidget()));
      await tester.pumpAndSettle();

      final campoValor = find.descendant(
        of: find.ancestor(
          of: find.text('💰 Quanto você tem para apostar?'),
          matching: find.byType(Card),
        ),
        matching: find.byType(TextField),
      );
      expect(campoValor, findsOneWidget);

      await tester.ensureVisible(campoValor);
      await tester.enterText(campoValor, '1.500,00');

      final botaoCalcular = find.widgetWithText(ElevatedButton, 'Calcular');
      await tester.ensureVisible(botaoCalcular);
      await tester.tap(botaoCalcular);
      await tester.pumpAndSettle();

      expect(find.text('Informe um valor válido maior que zero.'), findsNothing);
      expect(find.textContaining('Total usado:'), findsWidgets);
    },
  );
}
