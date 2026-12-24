// =========================================================================
// ARQUIVO: lib/modules/generator/domain/entities/opcao_bolao.dart
// =========================================================================
import 'package:equatable/equatable.dart';

/// Uma etapa de uma combinação em cascata de jogos que cabe dentro de um
/// valor informado pelo usuário (ex: valor de bolão).
///
/// A combinação em cascata parte do maior número de dezenas que cabe no
/// valor e, a cada etapa, reaproveita o valor que sobra na etapa anterior
/// para a próxima quantidade de dezenas (menor), até o jogo simples. Cada
/// etapa representa "N jogos de X dezenas", com o custo total e o valor que
/// ainda resta para as próximas etapas (ou o troco final, na última etapa).
class OpcaoBolao extends Equatable {
  /// Quantidade de dezenas por jogo (ex: 6 para jogo simples da Mega-Sena).
  final int numerosPorJogo;

  /// Quantos jogos dessa quantidade de dezenas cabem no valor restante nesta etapa.
  final int quantidadeJogos;

  /// Custo oficial de um único jogo com [numerosPorJogo] dezenas.
  final double custoPorJogo;

  /// Custo total de [quantidadeJogos] jogos (quantidadeJogos * custoPorJogo).
  final double custoTotal;

  /// Valor que resta após esta etapa — repassado para a próxima etapa
  /// (dezenas menores) ou, na última etapa, o troco final da combinação.
  final double troco;

  /// Texto de probabilidade do prêmio principal (ex: "1 em 50.063.860").
  final String odds;

  const OpcaoBolao({
    required this.numerosPorJogo,
    required this.quantidadeJogos,
    required this.custoPorJogo,
    required this.custoTotal,
    required this.troco,
    required this.odds,
  });

  @override
  List<Object?> get props => [
        numerosPorJogo,
        quantidadeJogos,
        custoPorJogo,
        custoTotal,
        troco,
        odds,
      ];
}
