> O procedimento atual de autenticação e envio está no [guia de Google Play com OIDC](GOOGLE-PLAY-OIDC.md). As referências abaixo a tags e chaves JSON são históricas.

# TASK-SDD — Gerador de números: publicação 1.0.0 na Google Play

Repo: `c1c3ru/apostamegasena` · branch: `play-store/apostamegasena` · PR draft: **#5**
Package: `com.c1c3ru.apostamegasena` · versão: `1.0.0+3` (versionCode 3)
Data: 2026-12-16 · Método: SDD (spec-first), loop engineering, Reflexion, Clean Code, SOLID,
TDD quando aplicável, Security by Design, DevSecOps, CI/CD.
Fonte de contexto: `~/workspace/play-store/apostamegasena/readiness.md` (auditoria de 2026-12-16).
**Nenhum build ou teste foi executado para escrever este documento. Nenhum resultado de
build/teste é afirmado aqui.**

## 1. Contexto

App Flutter "Gerador de Apostas — Loterias Brasileiras": gera combinações de números para
Mega-Sena, Lotofácil, Quina, Dupla Sena e Timemania (Timemania consta no README, mas não no
pubspec — divergência a confirmar, ver §7).

O usuário esclareceu: o app **SÓ gera números** — sem aposta com dinheiro real, sem
pagamento, sem link para apostar. Evidência lida na auditoria (pubspec completo, README
completo, AndroidManifest completo):

- `pubspec.yaml`: `flutter_bloc`, `flutter_modular`, `equatable`, `cupertino_icons`,
  `flutter_launcher_icons`, `shared_preferences`, `http 1.2.0` (consulta à API de
  resultados da Caixa), `share_plus 13.3.0`, `intl`, `package_info_plus 10.2.1`.
  **Não há** `in_app_purchase`, SDK de pagamento (Mercado Pago, Stripe etc.), nem
  `url_launcher`/webview — nenhuma dependência capaz de cobrar ou abrir link de operador.
- README: estratégias por frequência histórica, entropia de Shannon, sistema matemático e
  aleatoriedade pura, com métricas de auditoria e aviso sobre a Falácia do Apostador.
  Nada sobre apostar dinheiro, pagar ou resgatar prêmio.
- AndroidManifest: nenhuma permissão de pagamento, nenhuma activity de checkout; só a
  activity principal + `<queries>` para `share_plus`.

**Verificação pendente obrigatória — NÃO tratada como definitiva:** o diretório `lib/`
**não foi lido**. A busca por código (`pix`, `pagamento`, `in_app_purchase`, `apostar`,
`checkout`, `mercadopago`) falhou e depois a API do GitHub devolveu **HTTP 429 (rate
limit)** — parada obrigatória para esse provedor. Portanto não há leitura de
`lib/main.dart`, usecases, datasources nem da URL exata da API da Caixa. A publicação
**não deve ser tratada como definitiva** até a verificação do §4, Loop 0.

## 2. Objetivo

Publicar a versão 1.0.0 do app na Google Play Store, como **gerador de números** (não
como aposta real), com AAB assinado com chave de upload, ficha da loja em português,
política de privacidade pública, classificação etária respondida com honestidade e teste
fechado de 14 dias com 12 testadores (conta de desenvolvedor nova).

## 3. Escopo e não-escopo

### Escopo

1. Verificação em `lib/` de que não há pagamento, Pix, checkout, deep link de aposta nem
   envio de dados pessoais (§4, Loop 0 — pré-requisito de tudo).
2. Correção da assinatura de release (B1) e da permissão INTERNET (B3) — já no PR #5.
3. Resolução do conflito AGP 8.7.3 × `package_info_plus 10.2.1` (B2), validada por build
   real, não por hipótese.
4. Geração do AAB assinado (`flutter build appbundle --release`) com keystore de upload e
   confirmação de targetSdk 35 (B4, B5).
5. Assets da loja: ícone 512×512, gráfico de destaque 1024×500, prints (mín. 2, telefone)
   (B6, B7).
6. Ficha da loja e política de privacidade publicadas, com Data Safety coerente (B7, B8).
7. Questionário de classificação etária no Play Console, tratando o app como 18+
   (simulação de jogo de azar) (B9).
8. Teste fechado de 14 dias com no mínimo 12 testadores antes da produção (B10).

### Não-escopo

- Não adicionar aposta com dinheiro real, pagamento, Pix, checkout ou link para operador
  de apostas — em nenhuma hipótese.
- Não prometer garantia de prêmio em nenhum texto (loja, app ou política).
- Não mudar o package `com.c1c3ru.apostamegasena` nem reutilizar versionCode.
- Não publicar em produção sem o teste fechado (B10) e sem a decisão do nome (§7).
- Não subir keystore, `key.properties` ou qualquer credencial ao repo.

## 4. Requisitos

| # | Requisito | Origem |
|---|---|---|
| R1 | `lib/` lido e confirmado sem pagamento/Pix/checkout/link de aposta/envio de dados pessoais, com a URL da API da Caixa registrada | Verificação pendente (§1) |
| R2 | `buildTypes.release` usa `signingConfigs.release` (não `debug`) | B1 |
| R3 | Permissão `INTERNET` declarada no AndroidManifest | B3 |
| R4 | Build `flutter build appbundle --release` verde com a toolchain final (AGP + Gradle wrapper + JDK compatíveis) | B2, B4 |
| R5 | AAB assinado com a chave de upload; targetSdk 35 confirmado no build | B4, B5 |
| R6 | Ícone 512×512 PNG e gráfico 1024×500 prontos | B6, B7 |
| R7 | Mínimo 2 prints de telefone (recomendado 4–8) gerados do app | B7 |
| R8 | Ficha da loja em português, com isenção obrigatória e tratamento 18+ | B7, B9 |
| R9 | Política de privacidade em URL pública, coerente com o que `lib/` de fato faz | B8 |
| R10 | Data Safety declarado conforme R9 | B8 |
| R11 | Questionário de classificação etária respondido no Play Console | B9 |
| R12 | Teste fechado de 14 dias com ≥ 12 testadores concluído antes da produção | B10 |
| R13 | Timemania: lista real de modalidades confirmada no app (4 ou 5) e ficha ajustada | Divergência README × pubspec |
| R14 | UI em português simples, sem jargão técnico para o usuário final; isenção visível no app (tela inicial ou "Sobre") | Método standing |
| R15 | Nenhuma credencial, chave ou segredo no código ou no repo | Security by Design |

## 5. Critérios de aceitação (verificáveis)

- [ ] **CA-1 (Loop 0):** relatório de leitura de `lib/` listando os arquivos lidos e
  confirmando: (a) nenhuma chamada de pagamento/Pix/checkout; (b) nenhum link para casa
  de apostas ou operador; (c) URL da API de resultados e o que ela envia; (d) onde aparece
  o aviso de jogo responsável / 18+ na UI, se aparece. Sem este item, nenhum dos demais
  vale como "pronto para publicar".
- [ ] **CA-2:** `flutter analyze` sem erros; `flutter test` (se houver testes) verde — com
  saída registrada, nunca afirmada de memória.
- [ ] **CA-3:** `flutter build appbundle --release` verde com `key.properties` + keystore
  de upload; AAB gerado e assinado com a chave de upload (verificado, não assumido).
- [ ] **CA-4:** targetSdk 35 confirmado no artefato de build (não por delegação assumida).
- [ ] **CA-5:** AGP final compatível com `package_info_plus 10.2.1`, com Gradle wrapper e
  JDK coerentes (AGP 8.12.1 exige JDK 17; o app hoje usa Java 11 — ver nota do PR #5).
- [ ] **CA-6:** ícone 512×512, gráfico 1024×500 e ≥ 2 prints presentes e conferidos.
- [ ] **CA-7:** ficha da loja e política de privacidade publicadas nas URLs/posições
  finais; Data Safety coerente com a política.
- [ ] **CA-8:** classificação etária respondida no Play Console; app tratado como 18+ nos
  textos.
- [ ] **CA-9:** teste fechado com ≥ 12 testadores por 14 dias concluído; registro no
  Console.
- [ ] **CA-10:** divergência Timemania resolvida e ficha da loja ajustada à lista real.
- [ ] **CA-11:** nenhum segredo no repo (keystore, `key.properties`, chaves) — verificado
  por varredura antes do merge.

## 6. Plano em loops (especificar → implementar → testar → revisar → refletir)

### Loop 0 — Verificação pendente em `lib/` (pré-requisito, bloqueia tudo)

- **Especificar:** lista de arquivos a ler (`lib/main.dart`, módulos do gerador,
  datasources/http, `About`/easter egg) e o checklist CA-1.
- **Implementar:** leitura direta do código; registrar URL da API da Caixa e qualquer
  envio de dados.
- **Testar:** busca por `pix`, `pagamento`, `in_app_purchase`, `apostar`, `checkout`,
  `mercadopago`, `url_launcher`, deep links.
- **Revisar:** confrontar com o readiness.md; se houver qualquer indício de aposta real,
  **parar** e reavaliar o escopo com o usuário antes de qualquer outro loop.
- **Refletir:** a confirmação "só gera números" passa de provável a verificada — ou o
  plano muda.

### Loop 1 — Build (B1, B2, B3, B4, B5)

- **Especificar:** toolchain final (AGP, Gradle wrapper, JDK) e `key.properties`.
  **Atenção:** o `settings.gradle.kts` com AGP 8.12.1 foi **retido** do PR #5 porque
  AGP 8.12 exige JDK 17 e o app usa Java 11 — aplicar isolado quebraria o build.
  Wrapper Gradle é 8.14.
- **Implementar:** aplicar B1 + B3 (já no PR #5); resolver B2 com AGP + JDK coerentes.
- **Testar:** `flutter analyze`, `flutter test`, `flutter build appbundle --release`;
  confirmar targetSdk 35 e assinatura com a chave de upload (CA-2, CA-3, CA-4, CA-5).
- **Revisar:** ler o log do build; nada de "verde no papel".
- **Refletir:** registrar o que quebrou e o que mudou na toolchain (lição do
  bluetooth-mesh-app: AGP × `package_info_plus` 10.x já quebrou Release antes).

### Loop 2 — Assets e ficha da loja (B6, B7, B8, B9, R13, R14)

- **Especificar:** nome final na loja (decisão §7), lista real de modalidades (Timemania
  sim/não), textos da ficha (já em `docs/play-store/ficha-da-loja.md`).
- **Implementar:** ícone 512×512, gráfico 1024×500, prints; política em URL pública;
  isenção visível no app.
- **Testar:** conferir dimensões e formatos exigidos pela Play; revisar textos contra
  R8/R14 (sem promessa de prêmio, 18+ explícito).
- **Revisar:** Data Safety × política × comportamento real do app (CA-7).
- **Refletir:** o nome escolhido reduz o risco de classificação como jogo de azar?

### Loop 3 — Console, classificação e teste fechado (B9, B10)

- **Especificar:** conta Play Console, 12 testadores, lista de distribuição do teste
  fechado.
- **Implementar:** subir AAB em faixa de teste fechado; responder o questionário de
  classificação com honestidade.
- **Testar:** 14 dias de teste fechado; coletar feedback dos testadores.
- **Revisar:** classificação final do questionário; ajustes de ficha/assets se a revisão
  da Play pedir.
- **Refletir:** lições do teste fechado antes de pedir produção.

### Loop 4 — Produção (só após Loop 3)

- Promover para produção **somente** com autorização explícita do usuário, após CA-1 a
  CA-11 marcados. Sem merge, tag ou publicação por conta própria.

## 7. Riscos e pendências

| # | Item | Estado |
|---|---|---|
| B1 | Assinatura release (debug → release) | Resolvido no PR #5 |
| B2 | AGP 8.7.3 × `package_info_plus 10.2.1` | **Aberto** — settings.gradle.kts retido; AGP 8.12.1 exige JDK 17, app usa Java 11 |
| B3 | Permissão INTERNET | Resolvido no PR #5 |
| B4 | Sem AAB | **Aberto** — depende de B2 + keystore |
| B5 | targetSdk não confirmado (precisa 35) | **Aberto** — só se confirma no build |
| B6 | Ícone 512×512 | **Aberto** — sem PNG pronto |
| B7 | Ficha/prints/gráfico de destaque | **Aberto** — textos prontos, prints e gráfico faltam |
| B8 | Política de privacidade + Data Safety | **Aberto** — rascunho pronto, URL pública pendente, depende do Loop 0 |
| B9 | Classificação etária (simulação de jogo de azar, tratar como 18+) | **Aberto** — só sai do questionário no Console |
| B10 | Teste fechado 14 dias / 12 testadores | **Aberto** — depende da conta Play + testadores |

### Perguntas exatas ao usuário (do readiness.md)

1. **Nome na loja:** "Quer manter o nome 'Gerador de Apostas' na loja ou prefere
   'Gerador de Números — Loterias Brasileiras'?" (O package não muda; a troca reduz o
   risco de classificação como jogo de azar.)
2. **Ícone 512×512 e gráfico 1024×500:** "Me manda o ícone em alta resolução (ou
   confirma que posso usar o assets/icon.png do repo)?"
3. **Keystore de upload:** "Você já tem a keystore de release desse app, ou crio uma
   nova e te entrego o procedimento de guarda?"
4. **URL da política de privacidade:** "Onde publico a política de privacidade — no
   site/vercel do projeto ou em outra URL sua?"
5. **Conta Play Console:** "A conta Play Console já está ativa? Quem são os 12
   testadores para o teste fechado de 14 dias?"
6. **Timemania:** "O app inclui Timemania (10 números + time) ou só Mega-Sena, Lotofácil,
   Quina e Dupla Sena?"

## 8. O que NÃO fazer

- Não publicar o app como aposta real, nem insinuar isso em texto algum.
- Não prometer garantia de prêmio — nenhum número gerado aumenta a chance de ganhar.
- Não inventar confirmação do `lib/` — a verificação pendente é obrigatória e está
  registrada como tal (§1, Loop 0, CA-1).
- Não inventar resultado de build ou teste — só afirmar o que foi executado e lido.
- Não mergear o PR #5, não criar tag, não publicar na Play Store sem autorização
  explícita do usuário.
- Não subir keystore, `key.properties` ou qualquer credencial ao repo.
- Não aplicar o AGP 8.12.1 isolado (quebra o build com Java 11) — resolver toolchain
  completa no Loop 1.

## 9. Arquivos relacionados (nesta branch / PR #5)

- `docs/play-store/ficha-da-loja.md` — textos da ficha da loja (rascunho).
- `docs/play-store/politica-de-privacidade.md` — rascunho da política (depende do Loop 0).
- `android/app/build.gradle.kts` — assinatura release corrigida (B1).
- `android/app/src/main/AndroidManifest.xml` — permissão INTERNET (B3).
- Retido: `android/settings.gradle.kts` (AGP 8.7.3 → 8.12.1) — ver Loop 1.
