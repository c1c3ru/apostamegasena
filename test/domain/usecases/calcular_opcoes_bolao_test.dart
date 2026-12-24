// =========================================================================
// ARQUIVO: test/domain/usecases/calcular_opcoes_bolao_test.dart
// =========================================================================
import 'package:flutter_test/flutter_test.dart';
import 'package:gerador_de_apostas/modules/generator/data/number_lists.dart';
import 'package:gerador_de_apostas/modules/generator/domain/entities/combinacao_bolao.dart';
import 'package:gerador_de_apostas/modules/generator/domain/usecases/calcular_opcoes_bolao.dart';

void main() {
  late CalcularOpcoesBolaoUsecase usecase;

  setUp(() {
    usecase = const CalcularOpcoesBolaoUsecase();
  });

  CombinacaoBolao _combinacaoDe(List<CombinacaoBolao> lista, int tamanhoBase) =>
      lista.firstWhere((c) => c.tamanhoBase == tamanhoBase);

  group('CalcularOpcoesBolaoUsecase — Mega-Sena', () {
    test('R\$ 36,00 deve gerar só a combinação do jogo simples (6 dezenas), sem troco', () {
      final combinacoes = usecase(lottery: LotteryData.megaSena, valor: 36.00);

      expect(combinacoes, hasLength(1));
      final simples = combinacoes.single;
      expect(simples.tamanhoBase, 6);
      expect(simples.etapas, hasLength(1));
      expect(simples.etapas.single.quantidadeJogos, 6);
      expect(simples.custoTotal, 36.00);
      expect(simples.trocoFinal, 0.00);
    });

    test(
        'R\$ 755,00 deve retornar uma combinação por tamanho-base (6, 7, 8, 9), '
        'cada uma cascateando seu próprio troco pelos tamanhos menores', () {
      final combinacoes = usecase(lottery: LotteryData.megaSena, valor: 755.00);

      expect(combinacoes, hasLength(4));
      expect(combinacoes.map((c) => c.tamanhoBase), [6, 7, 8, 9]);

      // Base 6: jogo simples puro, sem tamanho menor para cascatear.
      final base6 = _combinacaoDe(combinacoes, 6);
      expect(base6.etapas, hasLength(1));
      expect(base6.etapas[0].numerosPorJogo, 6);
      expect(base6.etapas[0].quantidadeJogos, 20); // limitado pelo cap (755/6 = 125)
      expect(base6.etapas[0].custoTotal, 120.00);
      expect(base6.trocoFinal, closeTo(635.00, 0.001));

      // Base 7: 17 jogos de 7 dezenas, troco cascateado em 6 jogos de 6 dezenas.
      final base7 = _combinacaoDe(combinacoes, 7);
      expect(base7.etapas, hasLength(2));
      expect(base7.etapas[0].numerosPorJogo, 7);
      expect(base7.etapas[0].quantidadeJogos, 17);
      expect(base7.etapas[0].custoTotal, 714.00);
      expect(base7.etapas[1].numerosPorJogo, 6);
      expect(base7.etapas[1].quantidadeJogos, 6);
      expect(base7.trocoFinal, closeTo(5.00, 0.001));

      // Base 8: 4 jogos de 8, troco cascateado em 1 jogo de 7 + 6 jogos de 6.
      final base8 = _combinacaoDe(combinacoes, 8);
      expect(base8.etapas, hasLength(3));
      expect(base8.etapas[0].numerosPorJogo, 8);
      expect(base8.etapas[0].quantidadeJogos, 4);
      expect(base8.etapas[1].numerosPorJogo, 7);
      expect(base8.etapas[1].quantidadeJogos, 1);
      expect(base8.etapas[2].numerosPorJogo, 6);
      expect(base8.etapas[2].quantidadeJogos, 6);
      expect(base8.trocoFinal, closeTo(5.00, 0.001));

      // Base 9: 1 jogo de 9, 1 de 8, 1 de 7, 6 jogos de 6 — troco final R$ 5,00.
      final base9 = _combinacaoDe(combinacoes, 9);
      expect(base9.etapas, hasLength(4));
      expect(base9.etapas.map((e) => e.numerosPorJogo), [9, 8, 7, 6]);
      expect(base9.etapas.map((e) => e.quantidadeJogos), [1, 1, 1, 6]);
      expect(base9.custoTotal, 750.00);
      expect(base9.trocoFinal, closeTo(5.00, 0.001));
    });

    test('combinações devem vir ordenadas do menor para o maior tamanho-base', () {
      final combinacoes = usecase(lottery: LotteryData.megaSena, valor: 1000.00);
      final tamanhos = combinacoes.map((c) => c.tamanhoBase).toList();
      final tamanhosOrdenados = [...tamanhos]..sort();
      expect(tamanhos, tamanhosOrdenados);
    });

    test('limita a quantidade de jogos sugeridos por etapa (máx. 20)', () {
      // Valor suficiente para exigir 25 jogos de 20 dezenas (o maior custo da
      // tabela) na combinação cujo tamanho-base é 20 — deve ser limitado a 20.
      final combinacoes = usecase(lottery: LotteryData.megaSena, valor: 232560.00 * 25);
      final base20 = _combinacaoDe(combinacoes, 20);
      expect(base20.etapas.first.quantidadeJogos, CalcularOpcoesBolaoUsecase.maxJogosPorOpcao);
    });

    test('valor menor que o jogo mais barato retorna lista vazia', () {
      expect(usecase(lottery: LotteryData.megaSena, valor: 5.00), isEmpty);
    });

    test('valor zero ou negativo retorna lista vazia', () {
      expect(usecase(lottery: LotteryData.megaSena, valor: 0), isEmpty);
      expect(usecase(lottery: LotteryData.megaSena, valor: -10), isEmpty);
    });
  });

  group('CalcularOpcoesBolaoUsecase — outras loterias', () {
    test('Quina: R\$ 36,00 deve caber em 2 jogos de 6 dezenas (R\$ 18,00 cada), sem troco', () {
      final combinacoes = usecase(lottery: LotteryData.quina, valor: 36.00);
      expect(combinacoes, hasLength(1));
      final simples = combinacoes.single;
      expect(simples.etapas.single.quantidadeJogos, 2);
      expect(simples.custoTotal, 36.00);
      expect(simples.trocoFinal, 0.00);
    });
  });
}
