// =========================================================================
// ARQUIVO: lib/modules/generator/presenter/widgets/opcao_bolao_card.dart
// =========================================================================
import 'package:flutter/material.dart';
import '../../domain/entities/opcao_bolao.dart';

/// Exibe uma etapa da combinação em cascata ("N jogos de X dezenas")
/// calculada a partir de um valor de bolão, com custo total, o valor
/// repassado à próxima etapa (ou troco final, na última) e botão para gerar
/// os números dessa etapa.
class OpcaoBolaoCard extends StatelessWidget {
  final OpcaoBolao opcao;
  final Color color;
  final VoidCallback onGerar;
  /// Indica se esta é a última etapa da cascata — nesse caso [OpcaoBolao.troco]
  /// é o troco final da combinação, em vez do valor repassado adiante.
  final bool isUltimaEtapa;

  const OpcaoBolaoCard({
    Key? key,
    required this.opcao,
    required this.color,
    required this.onGerar,
    this.isUltimaEtapa = false,
  }) : super(key: key);

  String _formatarMoeda(double valor) =>
      'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';

  @override
  Widget build(BuildContext context) {
    final titulo = opcao.quantidadeJogos == 1
        ? '1 jogo de ${opcao.numerosPorJogo} dezenas'
        : '${opcao.quantidadeJogos} jogos de ${opcao.numerosPorJogo} dezenas';
    final rotuloTroco = isUltimaEtapa ? 'Troco final' : 'Sobra p/ próxima etapa';

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: color.withAlpha(128)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: color,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Custo: ${_formatarMoeda(opcao.custoTotal)}  •  '
                    '$rotuloTroco: ${_formatarMoeda(opcao.troco)}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Probabilidade: ${opcao.odds}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: color,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              onPressed: onGerar,
              child: const Text('Gerar', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
