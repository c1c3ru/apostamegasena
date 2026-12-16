# Política de Privacidade — Gerador de Apostas (rascunho)

RASCUNHO — não publicado, sem URL pública ainda. Precisa de uma URL pública para a ficha da loja (ver PENDENTE em `readiness.md`).
App: Gerador de Apostas (`com.c1c3ru.apostamegasena`), versão 1.0.0+3.
Última atualização: 16/12/2026.

> **Aviso sobre precisão:** este rascunho foi escrito a partir do `pubspec.yaml` e do `README.md` do repositório. Ele precisa ser confirmado contra o código em `lib/` (o que a chamada HTTP envia, se há analytics ou crash reporting) antes de publicar — ver "Verificação pendente" em `readiness.md`.

## 1. O que o app faz

O Gerador de Apostas gera combinações de números para as loterias brasileiras (Mega-Sena, Lotofácil, Quina, Dupla Sena e Timemania). O app **não realiza apostas, não vende bilhetes, não processa pagamentos e não tem vínculo com a Caixa Econômica Federal** ou com qualquer operador de loteria.

## 2. Dados que coletamos

**O app não coleta, não armazena em servidor e não compartilha dados pessoais.**

- Não pedimos nome, e-mail, CPF, endereço, localização ou dados de pagamento.
- Não há criação de conta nem login.
- As preferências e os jogos gerados são salvos **somente no aparelho**, por meio de armazenamento local (shared_preferences), e podem ser apagados ao limpar os dados do app ou desinstalá-lo.

## 3. Dados enviados pela rede

O app consulta resultados anteriores de loterias por meio de uma API pública de resultados. Essa consulta é uma leitura de dados públicos e **não envia dados pessoais** (não enviamos nome, e-mail, identificadores do aparelho ou os números que você gerou).

## 4. Compartilhamento

Se você tocar em "compartilhar", o app envia **somente os números que você escolheu compartilhar**, para o aplicativo que você selecionar (mensagens, e-mail etc.). O compartilhamento é uma ação sua e o conteúdo compartilhado fica sob sua responsabilidade.

## 5. Menores de idade

O app é destinado a **maiores de 18 anos**. Não coletamos dados de crianças ou adolescentes.

## 6. Jogo responsável

Loteria é jogo de azar. Nenhum número, estratégia ou estatística apresentada pelo app aumenta a probabilidade de ganhar. O app não garante prêmios. Jogue com responsabilidade e somente com valores que você pode perder.

## 7. Alterações nesta política

Se esta política mudar, a nova versão será publicada nesta mesma página, com a data de atualização. O uso continuado do app após a mudança indica concordância com a nova versão.

## 8. Contato

Dúvidas sobre esta política: [PENDENTE — e-mail de contato do desenvolvedor para incluir aqui].
