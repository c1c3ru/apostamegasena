// =========================================================================
// ARQUIVO: lib/modules/generator/domain/entities/combinacao_bolao.dart
// =========================================================================
import 'package:equatable/equatable.dart';
import 'opcao_bolao.dart';

/// Uma combinação completa de jogos para um valor de bolão, começando em um
/// "tamanho base" de dezenas (ex: 9 dezenas) e cascateando o troco de cada
/// etapa pelos tamanhos menores disponíveis, até o jogo simples.
///
/// Exemplo: para R$ 755,00 começando em 9 dezenas, [etapas] seria
/// [1 jogo de 9, 1 jogo de 8, 1 jogo de 7, 6 jogos de 6], com troco final
/// de R$ 5,00 na última etapa.
class CombinacaoBolao extends Equatable {
  /// Etapas da cascata, da maior para a menor quantidade de dezenas.
  /// A primeira etapa é sempre do tamanho base da combinação.
  final List<OpcaoBolao> etapas;

  const CombinacaoBolao({required this.etapas});

  /// Quantidade de dezenas da primeira etapa (tamanho que inicia a cascata).
  int get tamanhoBase => etapas.first.numerosPorJogo;

  /// Custo total somado de todas as etapas da combinação.
  double get custoTotal => etapas.fold(0.0, (soma, e) => soma + e.custoTotal);

  /// Troco final da combinação — o troco da última etapa da cascata.
  double get trocoFinal => etapas.last.troco;

  @override
  List<Object?> get props => [etapas];
}
