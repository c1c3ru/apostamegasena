// =========================================================================
// ARQUIVO: lib/modules/generator/generator_module.dart
// =========================================================================
import 'package:flutter_modular/flutter_modular.dart';
import './data/datasources/caixa_api_provider.dart';
import './data/repositories/bet_history_repository.dart';
import './data/repositories/lottery_repository.dart';
import './domain/usecases/generate_bets.dart';
import './presenter/bloc/generator_bloc.dart';
import './presenter/generator_page.dart';
import './presenter/history_page.dart';
import './presenter/statistics_page.dart';
import './presenter/comparison_page.dart';
import './presenter/privacy_policy_page.dart';
import './presenter/terms_page.dart';

class GeneratorModule extends Module {
  @override
  void binds(i) {
    // Repository
    i.addSingleton(BetHistoryRepository.new);
    // Datasource + repository de resultados da Caixa (frequências dinâmicas)
    i.addSingleton(CaixaApiProvider.new);
    i.addSingleton(LotteryRepository.new);
    // Usecase
    i.addSingleton(GenerateBetsUsecase.new);
    // BLoC
    i.addLazySingleton(GeneratorBloc.new);
  }

  @override
  void routes(r) {
    r.child('/', child: (context) => const GeneratorPage());
    r.child('/privacy', child: (context) => const PrivacyPolicyPage());
    r.child('/terms', child: (context) => const TermsPage());
    r.child(
      '/history',
      child: (context) =>
          HistoryPage(repository: Modular.get<BetHistoryRepository>()),
    );
    r.child(
      '/statistics',
      child: (context) {
        // Argumentos acessados dentro do callback para evitar crash na inicialização
        final args = Modular.args.data as Map<String, dynamic>;
        return StatisticsPage(
          bets: args['bets'] as List<List<int>>,
          lottery: args['lottery'],
        );
      },
    );
    r.child(
      '/comparison',
      child: (context) {
        // Argumentos acessados dentro do callback para evitar crash na inicialização
        final args = Modular.args.data as Map<String, dynamic>;
        return ComparisonPage(
          bets: args['bets'] as List<List<int>>,
          lottery: args['lottery'],
        );
      },
    );
  }
}
