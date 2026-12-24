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
  /// impraticável de apostas geradas de uma vez. A tela de geração manual
  /// (`GeneratorPage`) referencia esta mesma constante para seu próprio
  /// limite de apostas, então os dois não podem divergir silenciosamente.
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

    // Toda a aritmética da cascata é feita em centavos (inteiros) para evitar
    // que o arredondamento de ponto flutuante acumulado em subtrações
    // sucessivas faça uma etapa ser descartada por engano (ex: restante
    // ligeiramente abaixo do preço exato de um tamanho menor).
    final valorCentavos = _paraCentavos(valor);
    final dezenasAscendente = tabelaPrecos.keys.toList()..sort();
    final combinacoes = <CombinacaoBolao>[];

    for (final tamanhoBase in dezenasAscendente) {
      final custoBaseCentavos = _paraCentavos(tabelaPrecos[tamanhoBase]!.cost);
      if (custoBaseCentavos > valorCentavos) continue; // nem 1 jogo desse tamanho cabe no valor

      final etapas = _cascatearAPartirDe(
        tamanhoBase: tamanhoBase,
        tabelaPrecos: tabelaPrecos,
        valorCentavos: valorCentavos,
      );
      combinacoes.add(CombinacaoBolao(etapas: etapas));
    }

    return combinacoes;
  }

  static int _paraCentavos(double reais) => (reais * 100).round();

  /// Monta a cascata de etapas começando em [tamanhoBase]: compra o máximo de
  /// jogos desse tamanho com [valorCentavos] e repassa o troco pelos tamanhos
  /// disponíveis menores que [tamanhoBase] (do maior para o menor), até o
  /// jogo simples.
  List<OpcaoBolao> _cascatearAPartirDe({
    required int tamanhoBase,
    required Map<int, ({double cost, String odds})> tabelaPrecos,
    required int valorCentavos,
  }) {
    final tamanhosCascata = tabelaPrecos.keys
        .where((d) => d <= tamanhoBase)
        .toList()
      ..sort((a, b) => b.compareTo(a)); // do tamanhoBase para o menor

    int restanteCentavos = valorCentavos;
    final etapas = <OpcaoBolao>[];

    for (final numerosPorJogo in tamanhosCascata) {
      final info = tabelaPrecos[numerosPorJogo]!;
      final custoPorJogoCentavos = _paraCentavos(info.cost);
      if (custoPorJogoCentavos > restanteCentavos) continue;

      final quantidadeJogos = (restanteCentavos / custoPorJogoCentavos)
          .floor()
          .clamp(1, maxJogosPorOpcao);
      final custoTotalCentavos = custoPorJogoCentavos * quantidadeJogos;
      restanteCentavos -= custoTotalCentavos;

      etapas.add(OpcaoBolao(
        numerosPorJogo: numerosPorJogo,
        quantidadeJogos: quantidadeJogos,
        custoPorJogo: custoPorJogoCentavos / 100,
        custoTotal: custoTotalCentavos / 100,
        troco: restanteCentavos / 100,
        odds: info.odds,
      ));
    }

    return etapas;
  }
}
