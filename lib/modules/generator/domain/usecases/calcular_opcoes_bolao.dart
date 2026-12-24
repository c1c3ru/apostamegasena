// =========================================================================
// ARQUIVO: lib/modules/generator/domain/usecases/calcular_opcoes_bolao.dart
// =========================================================================
import '../../data/number_lists.dart';
import '../entities/lottery.dart';
import '../entities/opcao_bolao.dart';

/// Use case responsável por calcular, a partir de um valor em reais informado
/// pelo usuário (ex: valor de bolão), quais combinações de jogos ele pode
/// comprar para uma loteria — usando a tabela oficial de preços por
/// quantidade de dezenas ([LotteryData.betPriceTable]).
///
/// Para cada quantidade de dezenas suportada pela loteria cujo custo caiba no
/// valor informado, retorna uma [OpcaoBolao] com quantos jogos daquele tipo
/// cabem no valor, o custo total e o troco restante.
class CalcularOpcoesBolaoUsecase {
  const CalcularOpcoesBolaoUsecase();

  /// Limite de jogos por opção, para evitar sugerir uma quantidade
  /// impraticável de apostas geradas de uma vez (mesmo limite usado na
  /// geração manual de apostas da tela principal).
  static const int maxJogosPorOpcao = 20;

  /// Retorna as opções de jogo que cabem em [valor] para [lottery], ordenadas
  /// pela quantidade de dezenas por jogo (do jogo simples ao mais completo).
  ///
  /// Retorna lista vazia se [valor] for menor ou igual a zero, ou se nenhuma
  /// quantidade de dezenas da loteria couber no valor informado.
  List<OpcaoBolao> call({required Lottery lottery, required double valor}) {
    if (valor <= 0) return [];

    final tabelaPrecos = LotteryData.betPriceTable[lottery.type];
    if (tabelaPrecos == null || tabelaPrecos.isEmpty) return [];

    final dezenasDisponiveis = tabelaPrecos.keys.toList()..sort();
    final opcoes = <OpcaoBolao>[];

    for (final numerosPorJogo in dezenasDisponiveis) {
      final info = tabelaPrecos[numerosPorJogo]!;
      final custoPorJogo = info.cost;
      if (custoPorJogo > valor) continue;

      final quantidadeJogos =
          (valor / custoPorJogo).floor().clamp(1, maxJogosPorOpcao);
      final custoTotal = custoPorJogo * quantidadeJogos;

      opcoes.add(OpcaoBolao(
        numerosPorJogo: numerosPorJogo,
        quantidadeJogos: quantidadeJogos,
        custoPorJogo: custoPorJogo,
        custoTotal: custoTotal,
        troco: valor - custoTotal,
        odds: info.odds,
      ));
    }

    return opcoes;
  }
}
