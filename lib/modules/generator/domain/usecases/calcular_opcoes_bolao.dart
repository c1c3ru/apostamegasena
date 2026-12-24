// =========================================================================
// ARQUIVO: lib/modules/generator/domain/usecases/calcular_opcoes_bolao.dart
// =========================================================================
import '../../data/number_lists.dart';
import '../entities/combinacao_bolao.dart';
import '../entities/lottery.dart';
import '../entities/opcao_bolao.dart';

/// Use case responsável por calcular, a partir de um valor em reais informado
/// pelo usuário (ex: valor de bolão), quais combinações de jogos ele pode
/// comprar para uma loteria — usando a tabela oficial de preços por
/// quantidade de dezenas ([LotteryData.betPriceTable]).
///
/// Para cada quantidade de dezenas cujo custo cabe no valor informado (do
/// jogo simples ao mais completo), monta uma [CombinacaoBolao] que começa
/// comprando o máximo de jogos daquele tamanho e cascateia o troco pelos
/// tamanhos menores, até o jogo simples — em vez de desperdiçar o troco de
/// cada tamanho isoladamente.
class CalcularOpcoesBolaoUsecase {
  const CalcularOpcoesBolaoUsecase();

  /// Limite de jogos por etapa, para evitar sugerir uma quantidade
  /// impraticável de apostas geradas de uma vez (mesmo limite usado na
  /// geração manual de apostas da tela principal).
  static const int maxJogosPorOpcao = 20;

  /// Retorna uma [CombinacaoBolao] para cada tamanho de dezenas cujo custo
  /// cabe em [valor], ordenadas do jogo simples ao mais completo. Cada
  /// combinação começa naquele tamanho e cascateia o troco pelos tamanhos
  /// menores disponíveis na tabela, até o jogo simples.
  ///
  /// Retorna lista vazia se [valor] for menor ou igual a zero, ou se nenhuma
  /// quantidade de dezenas da loteria couber no valor informado.
  List<CombinacaoBolao> call({required Lottery lottery, required double valor}) {
    if (valor <= 0) return [];

    final tabelaPrecos = LotteryData.betPriceTable[lottery.type];
    if (tabelaPrecos == null || tabelaPrecos.isEmpty) return [];

    final dezenasAscendente = tabelaPrecos.keys.toList()..sort();
    final combinacoes = <CombinacaoBolao>[];

    for (final tamanhoBase in dezenasAscendente) {
      final custoBase = tabelaPrecos[tamanhoBase]!.cost;
      if (custoBase > valor) continue; // nem 1 jogo desse tamanho cabe no valor

      final etapas = _cascatearAPartirDe(
        tamanhoBase: tamanhoBase,
        tabelaPrecos: tabelaPrecos,
        valor: valor,
      );
      combinacoes.add(CombinacaoBolao(etapas: etapas));
    }

    return combinacoes;
  }

  /// Monta a cascata de etapas começando em [tamanhoBase]: compra o máximo de
  /// jogos desse tamanho com [valor] e repassa o troco pelos tamanhos
  /// disponíveis menores que [tamanhoBase] (do maior para o menor), até o
  /// jogo simples.
  List<OpcaoBolao> _cascatearAPartirDe({
    required int tamanhoBase,
    required Map<int, ({double cost, String odds})> tabelaPrecos,
    required double valor,
  }) {
    final tamanhosCascata = tabelaPrecos.keys
        .where((d) => d <= tamanhoBase)
        .toList()
      ..sort((a, b) => b.compareTo(a)); // do tamanhoBase para o menor

    double restante = valor;
    final etapas = <OpcaoBolao>[];

    for (final numerosPorJogo in tamanhosCascata) {
      final info = tabelaPrecos[numerosPorJogo]!;
      final custoPorJogo = info.cost;
      if (custoPorJogo > restante) continue;

      final quantidadeJogos =
          (restante / custoPorJogo).floor().clamp(1, maxJogosPorOpcao);
      final custoTotal = custoPorJogo * quantidadeJogos;
      restante -= custoTotal;

      etapas.add(OpcaoBolao(
        numerosPorJogo: numerosPorJogo,
        quantidadeJogos: quantidadeJogos,
        custoPorJogo: custoPorJogo,
        custoTotal: custoTotal,
        troco: restante,
        odds: info.odds,
      ));
    }

    return etapas;
  }
}
