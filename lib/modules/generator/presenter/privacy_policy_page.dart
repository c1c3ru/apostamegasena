// =========================================================================
// ARQUIVO: lib/modules/generator/presenter/privacy_policy_page.dart
// =========================================================================
import 'package:flutter/material.dart';

/// Tela de Política de Privacidade exibida dentro do app.
class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({Key? key}) : super(key: key);

  static const _sections = <(String, String)>[
    (
      '1. O que o app faz',
      'O Gerador de Números — Loterias Brasileiras gera combinações de '
          'números para as loterias brasileiras (Mega-Sena, Lotofácil, Quina, '
          'Dupla Sena e Timemania). O app não realiza apostas, não vende '
          'bilhetes, não processa pagamentos e não tem vínculo com a Caixa '
          'Econômica Federal ou com qualquer operador de loteria.',
    ),
    (
      '2. Dados que coletamos',
      'O desenvolvedor não mantém um cadastro com dados '
          'pessoais. Não pedimos nome, e-mail, CPF, endereço, localização ou '
          'dados de pagamento. Não há criação de conta nem login. As '
          'preferências e os jogos gerados são salvos no aparelho '
          '(sujeitos às configurações de backup do Android) e podem ser apagados ao limpar os dados do '
          'app ou desinstalá-lo.',
    ),
    (
      '3. Dados enviados pela rede',
      'O app consulta resultados anteriores de loterias por meio de uma API '
          'pública de resultados da Caixa. O serviço recebe o IP da conexão para responder. A consulta é de '
          'dados públicos e não inclui nome, e-mail, '
          'identificadores do aparelho ou os números que você gerou.',
    ),
    (
      '4. Compartilhamento',
      'Ao compartilhar, você envia ao aplicativo escolhido o nome da '
          'loteria, os números dos jogos e o nome deste app. Você escolhe '
          'o destinatário e decide se quer enviar a mensagem.',
    ),
    (
      '5. Chave Pix de apoio ao desenvolvedor',
      'O app exibe, de forma opcional, uma chave Pix para quem desejar '
          'presentear voluntariamente o desenvolvedor. É apenas uma chave '
          'copiada para a área de transferência: o app não processa nenhum '
          'pagamento e não tem acesso a nenhuma transação feita por você.',
    ),
    (
      '6. Menores de idade',
      'O app é destinado a maiores de 18 anos. Não coletamos dados de '
          'crianças ou adolescentes.',
    ),
    (
      '7. Jogo responsável',
      'Loteria é jogo de azar. Nenhum número, estratégia ou estatística '
          'apresentada pelo app aumenta a probabilidade de ganhar. O app não '
          'garante prêmios. Jogue com responsabilidade e somente com valores '
          'que você pode perder.',
    ),
    (
      '8. Alterações nesta política',
      'Se esta política mudar, a nova versão aparecerá nesta '
          'tela com a data de atualização. O uso '
          'continuado do app após a mudança indica concordância com a nova '
          'versão.',
    ),
    ('9. Contato', 'Dúvidas sobre esta política: cicerosilva.ifce@gmail.com'),
    (
      '10. Termos de Uso',
      'O aplicativo é uma ferramenta informativa para gerar combinações e '
          'consultar resultados públicos. Não realiza apostas, não vende '
          'bilhetes e não garante prêmios. A loteria envolve risco; use com '
          'responsabilidade. Você pode apagar jogos e preferências limpando '
          'os dados ou desinstalando o app. Ao compartilhar uma combinação, '
          'você escolhe o aplicativo e o destinatário. O uso deve respeitar '
          'a legislação aplicável. O tratamento descrito nesta política '
          'observa a finalidade, necessidade, transparência e segurança '
          'previstas nos arts. 6º, 17, 18 e 46 da Lei nº 13.709/2018 (LGPD). '
          'Desenvolvedor: c1c3ru.',
    ),
  ];

  static const String lastUpdated = '16/12/2026';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Política de Privacidade')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Gerador de Números — Loterias Brasileiras',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 4),
          Text(
            'Última atualização: $lastUpdated',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 20),
          for (final (title, body) in _sections) ...[
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 6),
            Text(body, style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 18),
          ],
        ],
      ),
    );
  }
}
