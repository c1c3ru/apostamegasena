// =========================================================================
// ARQUIVO: test/domain/usecases/calcular_opcoes_bolao_test.dart
// =========================================================================
import 'package:flutter_test/flutter_test.dart';
import 'package:gerador_de_apostas/modules/generator/data/number_lists.dart';
import 'package:gerador_de_apostas/modules/generator/domain/usecases/calcular_opcoes_bolao.dart';

void main() {
  late CalcularOpcoesBolaoUsecase usecase;

  setUp(() {
    usecase = const CalcularOpcoesBolaoUsecase();
  });

  group('CalcularOpcoesBolaoUsecase — Mega-Sena', () {
    test('R\$ 36,00 deve gerar 6 jogos simples (6 dezenas) sem troco', () {
      final opcoes = usecase(lottery: LotteryData.megaSena, valor: 36.00);

      final jogoSimples = opcoes.firstWhere((o) => o.numerosPorJogo == 6);
      expect(jogoSimples.quantidadeJogos, 6);
      expect(jogoSimples.custoPorJogo, 6.00);
      expect(jogoSimples.custoTotal, 36.00);
      expect(jogoSimples.troco, 0.00);

      // R$ 42,00 (custo de um jogo de 7 dezenas) não cabe em R$ 36,00
      expect(opcoes.any((o) => o.numerosPorJogo == 7), isFalse);
    });

    test('R\$ 50,00 deve caber em 6 dezenas (8 jogos) e em 7 dezenas (1 jogo)', () {
      final opcoes = usecase(lottery: LotteryData.megaSena, valor: 50.00);

      final seis = opcoes.firstWhere((o) => o.numerosPorJogo == 6);
      expect(seis.quantidadeJogos, 8); // 50 / 6 = 8,33 -> 8
      expect(seis.custoTotal, 48.00);
      expect(seis.troco, closeTo(2.00, 0.001));

      final sete = opcoes.firstWhere((o) => o.numerosPorJogo == 7);
      expect(sete.quantidadeJogos, 1); // 50 / 42 = 1,19 -> 1
      expect(sete.custoTotal, 42.00);
      expect(sete.troco, closeTo(8.00, 0.001));
    });

    test('opções devem vir ordenadas por quantidade de dezenas crescente', () {
      final opcoes = usecase(lottery: LotteryData.megaSena, valor: 1000.00);
      final dezenas = opcoes.map((o) => o.numerosPorJogo).toList();
      final dezenasOrdenadas = [...dezenas]..sort();
      expect(dezenas, dezenasOrdenadas);
    });

    test('limita a quantidade de jogos sugeridos por opção (máx. 20)', () {
      final opcoes = usecase(lottery: LotteryData.megaSena, valor: 1000000.00);
      final seis = opcoes.firstWhere((o) => o.numerosPorJogo == 6);
      expect(seis.quantidadeJogos, CalcularOpcoesBolaoUsecase.maxJogosPorOpcao);
    });

    test('valor menor que o jogo mais barato retorna lista vazia', () {
      final opcoes = usecase(lottery: LotteryData.megaSena, valor: 5.00);
      expect(opcoes, isEmpty);
    });

    test('valor zero ou negativo retorna lista vazia', () {
      expect(usecase(lottery: LotteryData.megaSena, valor: 0), isEmpty);
      expect(usecase(lottery: LotteryData.megaSena, valor: -10), isEmpty);
    });
  });

  group('CalcularOpcoesBolaoUsecase — outras loterias', () {
    test('Quina: R\$ 36,00 deve caber em 2 jogos de 6 dezenas (R\$ 18,00 cada)', () {
      final opcoes = usecase(lottery: LotteryData.quina, valor: 36.00);
      final seis = opcoes.firstWhere((o) => o.numerosPorJogo == 6);
      expect(seis.quantidadeJogos, 2);
      expect(seis.custoTotal, 36.00);
      expect(seis.troco, 0.00);
    });
  });
}
