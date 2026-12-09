# PROGRESS.md — Evolução no Flutter Lab

> Regra: um conceito só passa a **Dominado** com três provas: (1) implementei sem ajuda, (2) depurei um bug nesse tema, (3) expliquei-o por palavras minhas.

## Estado atual

- **Data de início:** 2026-11-12
- **Projeto:** `C:\Users\josec\Desktop\flutter_lab` (pacote `flutter_lab`; Android `com.joseclaudino.flutter_lab`; iOS `com.joseclaudino.flutterLab`)
- **Flutter / Dart:** 3.32.4 / SDK `^3.8.1`. **Desatualizado**: `flutter upgrade` por fazer.
- **Git:** inicializado (commits de nome, ícone e splash).
- **Módulo atual:** M2 Como o Flutter funciona por dentro (começa 2026-12-03 com auditoria do conteúdo vs docs.flutter.dev + Code With Andrea). M1 fechado com dívida: Aula 13 (==/hashCode/copyWith) teste relâmpago 1,5/3 → movida para o M7 (estado/Riverpod, com Freezed) como obrigatória; ValueKey no M2 usa ==. Pendentes (não bloqueiam): conclusões da 5a e da Etapa 6, ver o Crashlytics, release `v2.0.2`, commit; M0 Aula 3 em estudo (reteste no aquecimento do M1); FVM → quando atualizar o SDK (M16); Git branches + `logcat` filtrado → M13/M15. EX-001 fica `Em estudo` e é revisto no EX-002.
- **Próximo passo:** Etapa 5a (Remote Config + diálogo de atualização) → depois M0 completo → M1. Também → depois teste do EX-001 dentro do EX-002.
- **Diagnóstico inicial:** por fazer (perguntas A1–C4)

## Competências

Estados: `Não iniciado` · `Em estudo` · `Praticado` · `Dominado` · `Repetir`

| Módulo | Tema | Estado | Provas (implementei / depurei / expliquei) | Notas |
|---|---|---|---|---|
| M0 | Ambiente, modos debug/profile/release | Em estudo | ☑ ☐ ☐ | Debugger: sabe o que faz cada comando (F7/F8/Shift+F8/F9, Evaluate, Frames); falta fluência no método. Praticar com um mini-exercício em cada aula do M1 |
| M0.5 | Splash nativo | Em estudo | ☐ ☑ ☐ | Bug do Stack encontrado; teste no EX-002 |
| M0.5 | Versionamento | Praticado | ☑ ☑ ☑ | Teste relâmpago 3/3 (100%). Viu INSTALL_FAILED_VERSION_DOWNGRADE na prática |
| M0.5 | CI (GitHub Actions) | Em estudo | ☑ ☑ ☐ | CI verde (analyze+test+build+artifact). Depurou falha do Analyze (Flutter 3.32.4 local vs stable novo → versão fixada). Falta explicar reprodutibilidade por palavras próprias; aprofundar no M16 |
| M0.5 | CD 4a: assinatura release na CI | Praticado | ☑ ☑ ☑ | 1.º teste ~55% → revisão → novo teste ~93%. Falta: fazer o backup encriptado da keystore numa pen |
| M0.5 | CD 4b: Firebase App Distribution | Praticado | ☑ ☑ ☑ | Manual + CI automática; releases só com tags `v*` (versionName da tag). Teste 40% → revisão → reteste ~95%. Pendente: fazer a 1.ª release real com `git tag v2.0.2` |
| M0.5 | 5a Update via Remote Config | Em estudo | ☑ ☐ ☐ | Firebase ligado (minSdk 24); UpdateService + UpdateGate; experiências A–E feitas (offline mantém último valor ativado). Falta: conclusões e teste |
| M0.5 | 5b In-App Updates (Play) | Adiado | ☐ ☐ ☐ | Precisa de conta Play Console → M16 |
| M0.5 | 6 Observabilidade básica | Em estudo | ☑ ☑ ☐ | AppLogger + Crashlytics (FlutterError.onError + platformDispatcher.onError); arranque à prova de falhas (try/catch no Firebase.initializeApp); UpdateService robusto. Falta: confirmar relatórios no Crashlytics + conclusões |
| M1 | Dart: null safety, OOP, sealed, patterns | Não iniciado | ☐ ☐ ☐ | |
| M1 | Dart: event loop, Future, Stream, Isolates | Não iniciado | ☐ ☐ ☐ | |
| M2 | Widget / Element / RenderObject, rebuilds, keys | Não iniciado | ☐ ☐ ☐ | |
| M3 | Constraints, responsivo, adaptativo | Não iniciado | ☐ ☐ ☐ | |
| M4 | UI personalizada, design system | Não iniciado | ☐ ☐ ☐ | |
| M5 | Input, formulários, gestos, acessibilidade | Não iniciado | ☐ ☐ ☐ | |
| M6 | Navegação, go_router | Não iniciado | ☐ ☐ ☐ | |
| M7 | Estado, Riverpod | Não iniciado | ☐ ☐ ☐ | |
| M8 | Arquitetura MVVM | Não iniciado | ☐ ☐ ☐ | |
| M9 | Rede, dados, offline | Não iniciado | ☐ ☐ ☐ | |
| M10 | Firebase | Não iniciado | ☐ ☐ ☐ | |
| M11 | Listas, media, vídeo | Não iniciado | ☐ ☐ ☐ | |
| M12 | Animações | Não iniciado | ☐ ☐ ☐ | |
| M13 | Nativo e plataforma | Não iniciado | ☐ ☐ ☐ | |
| M14 | Testes | Não iniciado | ☐ ☐ ☐ | |
| M15 | Performance, DevTools | Não iniciado | ☐ ☐ ☐ | |
| M16 | Produção, deploy, manutenção | Não iniciado | ☐ ☐ ☐ | |

## Dificuldades identificadas

- Explicar por palavras próprias a fronteira entre o splash nativo e o primeiro frame do Flutter (o pacote gerou o nativo; conceitos `deferFirstFrame`/`allowFirstFrame` novos).
- Constraints: um `Stack` dentro do `body` do `Scaffold` recebe constraints soltas e fica do tamanho do maior filho (rever no M3).

## Diário de sessões

### 2026-11-12
- Definido o objetivo: Flutter de A a Z, apps rápidas, fluidas e personalizadas, prontas para produção.
- Definida a arquitetura: MVVM oficial + Riverpod; Lab como app catálogo.
- Definida a estratégia: Lab 80% / Scout App 20%; cada prática termina num deploy.
- Projeto recriado como `flutter_lab` com `--org com.joseclaudino` e `--platforms android,ios`.
- Nome visível do iOS já é "Flutter Lab"; o do Android ainda é `flutter_lab` (EX-001, Passo A).
- Próximo: diagnóstico A1–C4 e EX-001.

### 2026-11-25
- Fluxo das aulas atualizado no `CLAUDE.md` (7 passos, ≥ 80% para avançar).
- EX-001: observado no telemóvel que o splash nativo mostra o ícone só quando a app é aberta pelo launcher (pelo `flutter run`, no Android 12+, aparece só a cor).
- EX-001: encontrado bug de layout: o logo da `IntroScreen` aparecia no canto superior esquerdo (Stack com constraints soltas). Correção em curso.
- EX-001 fica `Em estudo`: conclusões e teste adiados para o EX-002, que trabalha o mesmo fluxo. Avança-se para a Etapa 2 (versionamento).
- Aula 2 (versionamento): builds 1.3.1+7 e 2.0.0+8; experiência de downgrade (2.0.1+1 recusado: o Android compara só o versionCode). Teste relâmpago 3/3 → aprovado. Frase em inglês pendente.
- Aula 3 (CI): repositório no GitHub (joselopesdf/flutter_lab), `.github/workflows/ci.yml` criado. Execução #1 ❌ no Analyze (deprecation do `material.dart` no Flutter ≥3.47); corrigido fixando `flutter-version: 3.32.4` e `setup-java@v5` → ✅. Descarregou o artifact. Regra nova no CLAUDE.md: um tema de cada vez. Pendente: migrar para `material_ui` e atualizar o SDK (manutenção, mais tarde).

### 2026-11-26/27
- Aula 4a (assinatura): keystore criada fora do projeto, `key.properties` ignorado, Gradle com fallback para debug, NDK 27 fixado. Viu ao vivo VERSION_DOWNGRADE (pubspec em +2) e depois UPDATE_INCOMPATIBLE (chave de debug vs upload key). Secrets no GitHub + step Decode keystore (só em push) + Verify signature → CI verde, assinada por "veiga tec, Praia".
- Bugs resolvidos: placeholder na storePassword; APK antigo após build falhado; secret com nome diferente (`JOSE_KEYSTORE`) chegava vazio sem erro → descoberto lendo o log.
- Teste: 55% → revisão (Base64 não é cifragem; PRs não recebem a chave; backup) → reteste ~93% → aprovado.
- Aula 4b (CD): projeto Firebase `flutter-lab` separado do ScoutPro; app registada (corrigido `om.` → `com.`); envio manual + instalação pelo App Tester ✅. Service account `github-ci-appdistribution` só com *Firebase App Distribution Admin* (não a do Admin SDK); secrets `FIREBASE_SERVICE_ACCOUNT` e `FIREBASE_APP_ID`; build number automático `100 + GITHUB_RUN_NUMBER`; release notes via `env:` (anti script injection). Run #6 tudo verde.
- Releases só com tags `v*`: push normal = analyze/test/build (chave de debug, sem distribuir); tag = chave + versionName da tag + App Distribution. Teste da 4b aprovado no reteste.

### 2026-11-30
- Remote Config configurado; experiências A–E do aviso de atualização (opcional, obrigatório com PopScope/barrierDismissible, offline usa último valor ativado). Telemóvel de teste: Samsung Galaxy A12 (SM-A125F), gama baixa — útil para o M15.
- Alerta do GitHub secret scanning sobre a API key do Firebase em `firebase_options.dart`: não é segredo (identifica o projeto); rever restrições da chave e fechar como false positive.
- Objetivo da semana: fechar o M0.5 e o M0, e começar o M1.
- Decisão: avançar já para o M1. Pendentes registados: conclusões + teste da 5a, Etapa 6 (observabilidade), M0 (debugger é praticado dentro do M1).
- Decisão revista: fazer tudo como deve ser — fechar o M0.5 e o M0 antes do M1.
- Debugger no IntelliJ: reproduziu o arranque partido (throw antes do Firebase) → app presa no splash; corrigiu com try/catch; leu stack traces (primeiro frame com `flutter_lab`); usou Evaluate. Ainda sem fluência no fluxo de depuração → método "Over até ficar errado, depois Into" para praticar no M1.
- Decisão: saltar FVM e Aula 4 do M0 por agora (não bloqueiam o M1). Aula 3 (hot reload/restart, JIT/AOT) teste ~35% → revisão dada; reteste no aquecimento do M1.

### 2026-12-01
- Git profissional: branch `docs/readme`, PR #1, a CI apanhou `avoid_print` (exercício em `lib/`) antes de chegar à main; correção no branch; merge commit pelo GitHub; branch apagado; `git pull` + `git log --graph`. Lições: nunca trabalhar direto na main; merge antes de limpar.
- README em inglês publicado (portfólio). M0 fechado (FVM → M16; logcat praticado). Início do M1.
- M1 Aula 1 (tipos, null safety, final/const/late): `dart_lab/m1/` criado (excluído do analyzer). Teste ~70% → revisão → explicou final vs const por palavras próprias (correto) → desafio da ficha do jogador feito (tryParse, ??, promoção de tipo sem `!`, lista final com add, sub-18). Aprovado.
- M1 Aula 2 (funções e closures): previu F1/G2/H1/I3 do contador; viu erro de compilação de scope (`jogo`) vs erro de execução; desafio do avaliador (fábrica de closures com parâmetros nomeados/required/default) → extremo 7.33, médio 6.83, defesa 6.71 calculado à mão. Dificuldade inicial: chamar parâmetros nomeados por posição. Teste 4/5 (faltou first-class) → aprovado.
- M1 Aula 3 (coleções): 1.º teste ~30% (lazy e sort em lista const) → desafio de performance com 100 000 jogadores: lazy x3 = 300 000 avaliações/62 ms vs toList x1 = 100 000/20 ms. Explicou o lazy ("cozinhar de novo") e o [...plantel]..sort por palavras próprias → aprovado. Ligação: o lazy é um bug de performance real em build().
- M1 Aula 4 (classes e construtores) ⭐: Player com const/named/redirecting/factory fromJson/static/getters; const vs final no assert (compilação vs execução); assert desaparece em release → throw para dados de fora; factory ≠ só singleton. Modelação (maior dificuldade): método dos 6 passos + dicionário frase→código; relações 1:N/N:N com ids; Avaliacao V1 → V2 por posição: enum Categoria com peso (técnica 0.5 > tática 0.3 > física 0.2, definições do analista), catálogo const por posição, construtor privado + factory criar que valida, notaFinal ponderada. Precisou de passos mais pequenos (o ficheiro grande assustou). Teste ~85% → aprovado. Pendente: juntar o defesa ao catálogo sem mexer na classe.
- M1 Aula 5 (herança/abstract/interface/sealed): explicação + eventos de jogo em `aula05_sealed.dart`; percebeu a utilidade do sealed (estados impossíveis, dados próprios por estado, switch exaustivo; usado em BLoC). Experiência da Lesao não feita → praticar na Aula 8 (patterns). Praticado parcial.
- M1 Aula 6 (mixins/extensions): percebeu o mixin (Favoritavel, SingleTickerProviderStateMixin); extension: dúvida sobre o `this` implícito esclarecida; escreveu uma extension com 2 erros (getter sem nome; chamar pelo nome da extension) → corrigido. Feito.
- M1 Aula 7 (generics/enums): diz que já conhecia; percebeu melhor os enums com campos e os generics (Pagina<T>, T extends num). Sem prática feita → Praticado parcial. Pediu foco no que mais ajuda a entender Flutter → ordem do resto do M1 reorganizada (async primeiro).
- Plano do resto do M1: Aulas 8, 9 e 11 em resumo (explicação clara); Isolates + EXP 2 movidos para o M15; foco em 10 (async) e 13 (imutabilidade) antes do M2.
- M1 Aulas 8, 9 e 11 (resumo): records/patterns (destructuring no switch), Result<T> sealed (erro no tipo), Future vs Stream (+ cancel). 3/3 no teste de compreensão. Aprofundar no M7/M8/M10.

### 2026-12-02
- M1 Aula 10 (event loop/async) ⭐: widget passo a passo das filas (síncrono → microtasks → eventos). Previu A C F D B E e A X B Y C (confirmado com `dart run`). Mini app `lib/ui/lab/aula10_mounted_demo.dart` (`flutter run -t`): reproduziu `setState() called after dispose()` (ordem 1 → X → 2 → erro), leu o stack trace e corrigiu sozinho com `if (!mounted) return;` + log próprio. Teste de saída 2/5 (Future.value().then tratado como evento; await com delay zero; respostas incompletas) → revisão + tabela das filas → reteste: R1 completa (3 2 4 1 com filas), R2 justificada → aprovado.
- Lições: o await pausa a função, não a app nem a cancela; nada do código Dart corre "em segundo plano" (quem espera é o sistema); depois de qualquer await num State, verificar `mounted` antes de setState/context/Navigator/SnackBar. Padrão a corrigir: responder a correr e saltar partes da pergunta (ordem, justificação).
- M1 Aula 13 iniciada: passo 1 (identidade vs dados: a==b false, a==c true, Set/List contains false) corrido sem previsões. Parte A (só ==) e Parte B (hashCode) ficam para o aquecimento de amanhã (15 min), seguidas do teste relâmpago de saída do M1 → M2 (com auditoria do conteúdo do M2 contra docs.flutter.dev + Code With Andrea).
- Pendentes de resposta: data da 1.ª candidatura (proposta: 31/03/2027) e 2 verificações concretas (performance + segurança) para rever código gerado por IA. TPC da semana: 10 vagas Flutter pleno (PT/remoto) → tabela de requisitos vs plano.
- PR #2 (chore/m1-dart-lab) com merge: M1 guardado no GitHub.
- Teste relâmpago Aula 13: 1,5/3 (Set vs List sem hashCode não percebido; colisões não respondido; final/consistência certo). Decisão do aluno: avançar para o M2; ==/hashCode/copyWith passam a item obrigatório no M7.

### 2026-12-03
- Compromissos: 1.ª candidatura OU ScoutPro em teste fechado até **2027-04-01**; estudo **≥ 2 h/dia**, alternando dia de lab / dia de ScoutPro (dia de Scout só aplica o que já passou no lab; termina com PR).
- ScoutPro: nicho a decidir na sexta 2026-12-04 com dados (falar com 2 jogadores + validar à mão o "currículo de futebolista" com 5 jogadores). Hipótese atual: perfil + avaliação por posição + link partilhável; feed/assinaturas/gamificação só depois.
- Pesquisa de 10 vagas (VGV, Valtech PT, ExpressVPN, NinjaTrader, Search26 Londres…): BLoC aparece tanto como Riverpod → propor BLoC no M7. Barreira real: 2–5 anos + app publicada.
- M2 Aula 1 (3 árvores): frases iniciais → widget "renderiza" (errado: é planta imutável), element incompleto (guarda State + RenderObject; é o BuildContext), RenderObject certo (só RenderObjectWidgets criam render objects).

### 2026-12-09
- Pausa 2026-12-04 a 12-08 (motivo familiar). Retomado.
- Pasta dart_lab/m1 apagada por engano (staged) → recuperada com `git restore --staged` + `git restore` graças ao PR #2.
- M2 Aula 1 (3 árvores) ✅: viu o "How Flutter works" ep. 1–2. Previsões escritas ANTES de correr (P1 0, P2 initState, P3 3) → resultado ao contrário (P1 3 com didUpdateWidget; P3 0 com dispose/initState). Percebeu a regra `canUpdate` (runtimeType + key), initState vs didUpdateWidget vs dispose, e que ser "outro objeto widget" não interessa. Teste 2/3 → reteste com ValueKey 2/2 (justificação pedida 2x). Aprovado.
- Hoje consigo: prever quando o State sobrevive ou morre num rebuild, e explicar porquê.
- Novo ritmo (decisão do aluno): dias úteis = lab Flutter (≥2 h); fim de semana = ScoutPro. 1.º fim de semana Scout: 12–13 dez (nicho validado com jogadores + repo + initial-requirements.md). Regra: se falharem 2 fins de semana seguidos, volta a alternância dia sim/dia não. Meta mantém-se: ScoutPro em teste fechado até 2027-04-01.
- M2 Aula 2 (setState, const, ep. 3) ✅: previsões certas (sem const reconstrói, com const nunca; setState do Banco não toca no Pai). Não reparou na ausência de "Banco: build" → lição: procurar também o que NÃO aparece. Teste 58% (vago: "estático", "rerenderizar", não respondeu se o estado era perdido) → reteste por experiência: sem const no Banco, Pai rebuild → "Banco: build (suplentes = 2)" → rebuild ≠ perder estado. Lição extra: confirmar que o código a correr é o que pensamos (const voltou sozinho, output antigo colado). Aprovado.
- Hoje consigo: explicar porque um widget const é saltado (mesmo objeto canonicalizado) e provar que rebuild não apaga o State.

