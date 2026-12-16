import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gerador_de_apostas/app/app_module.dart';
import 'package:gerador_de_apostas/app/app_widget.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('abre a política pelo rodapé e volta ao gerador', (tester) async {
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
    expect(find.textContaining('maiores de 18 anos'), findsOneWidget);
    final link = find.widgetWithText(TextButton, 'Política de Privacidade');
    await tester.ensureVisible(link);
    await tester.tap(link);
    await tester.pumpAndSettle();
    expect(find.textContaining('Timemania'), findsOneWidget);
    await tester.scrollUntilVisible(find.textContaining('@gmail.com'), 300);
    expect(find.text('9. Contato'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(link, findsOneWidget);
  });
}
