// =========================================================================
// ARQUIVO: lib/modules/generator/domain/entities/opcao_bolao.dart
// =========================================================================
import 'package:equatable/equatable.dart';

/// Uma opção de combinação de jogos que cabe dentro de um valor informado
/// pelo usuário (ex: valor de bolão).
///
/// Cada opção representa "N jogos de X dezenas", com o custo total e o
/// troco restante após a compra.
class OpcaoBolao extends Equatable {
  /// Quantidade de dezenas por jogo (ex: 6 para jogo simples da Mega-Sena).
  final int numerosPorJogo;

  /// Quantos jogos dessa quantidade de dezenas cabem no valor informado.
  final int quantidadeJogos;

  /// Custo oficial de um único jogo com [numerosPorJogo] dezenas.
  final double custoPorJogo;

  /// Custo total de [quantidadeJogos] jogos (quantidadeJogos * custoPorJogo).
  final double custoTotal;

  /// Valor que sobra do valor informado após a compra dos jogos.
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
