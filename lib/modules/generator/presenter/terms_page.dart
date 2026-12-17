import 'package:flutter/material.dart';

class TermsPage extends StatelessWidget {
  const TermsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Termos de Uso')),
        body: ListView(
          padding: EdgeInsets.all(20),
          children: [
            Text(
              'Gerador de Números — Loterias Brasileiras',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            SizedBox(height: 16),
            Text(
              'O app ajuda a gerar combinações e consultar resultados públicos. '
              'Não realiza apostas, não vende bilhetes e não garante prêmios. '
              'Loteria envolve risco; jogue com responsabilidade e apenas com '
              'valores que você pode perder. Você escolhe se compartilha os '
              'números gerados e para qual aplicativo ou destinatário. As '
              'preferências ficam no aparelho e podem ser apagadas limpando os '
              'dados do app ou desinstalando-o. O tratamento descrito na Política '
              'de Privacidade observa os princípios do art. 6º, os direitos dos '
              'arts. 17 e 18 e a segurança do art. 46 da Lei nº 13.709/2018 '
              '(LGPD). Isso não constitui certificação ou parecer jurídico. '
              'Desenvolvedor: c1c3ru.',
            ),
          ],
        ),
      );
}
