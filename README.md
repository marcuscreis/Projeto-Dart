# Gramática Fácil 2.0

App Flutter de estudo de Gramática, refeito a partir da versão 1 usando o que
foi visto nas atividades da disciplina (Turma H).

## O que tem no app

- **Início**: progresso real (conteúdos estudados), meta diária de questões e atalhos.
- **Conteúdos**: 5 assuntos com resumo, texto e exemplos. Botão "Marcar como estudado".
- **Praticar**: simulado que você monta (assuntos, quantidade, embaralhar) e o jogo **Classe Certa**.
- **Vídeos**: abre videoaulas no YouTube.
- **Perfil**: dados do aluno, estatísticas, editar perfil, zerar progresso e "Sobre".
- Tudo fica salvo no aparelho (perfil, progresso e recorde).

## Onde está cada conceito das atividades

| Atividade | Onde ver no código |
|---|---|
| Interface Adaptativa | `core/responsive/breakpoints.dart`, `presentation/widgets/layout_adaptativo.dart`, `pages/shell/main_shell.dart` (menu embaixo × lateral), `pages/conteudos/conteudos_page.dart` (lista + detalhe lado a lado) |
| Widgets de Formulários | `pages/perfil/editar_perfil_page.dart` e `pages/simulado/configurar_simulado_page.dart` |
| Navegação com Flutter | `routes/app_routes.dart` (rotas nomeadas), `pages/perfil/perfil_page.dart` (tela que devolve dados), `pages/simulado/questoes_page.dart` (PopScope) |
| Device Preview Package | `main.dart` e `app.dart` |
| Widgets e Pacotes Flutter | `pubspec.yaml` (google_fonts, url_launcher, shared_preferences, device_preview, flutter_launcher_icons) |
| Personalização do Nome e Ícone | `assets/icon/`, seção `flutter_launcher_icons` do `pubspec.yaml`, `android:label` |
| Desenvolvendo um Jogo | `pages/jogo/jogo_page.dart` e `pages/jogo/regras_jogo.dart` |

Os pontos principais estão marcados no código com comentários `CONCEITO (...)`.

## Como rodar

O zip traz só o código (`lib`, `assets`, `test`, `pubspec.yaml`). As pastas
de cada plataforma são criadas pelo próprio Flutter:

```bash
cd gramatica_facil_v2
flutter create . --project-name gramatica_facil --org br.edu.ifsuldeminas --platforms android,ios,web
flutter pub get
dart run flutter_launcher_icons   # gera o ícone
flutter run -d chrome             # bom para ver o Device Preview
```

O `flutter create .` não apaga nada que já existe, só cria o que falta.

### Nome embaixo do ícone

Depois do `flutter create`, troque o nome que aparece no celular:

- Android: `android/app/src/main/AndroidManifest.xml` → `android:label="Gramática Fácil"`
- iOS: `ios/Runner/Info.plist` → `CFBundleDisplayName` = `Gramática Fácil`

### Gerar o APK

```bash
flutter build apk --release
```

O arquivo sai em `build/app/outputs/flutter-apk/app-release.apk`.
Neste repositório o APK também é gerado sozinho pelo GitHub Actions
(`.github/workflows/apk.yml`) e fica na aba **Releases**.

### Device Preview

Liga sozinho em modo debug e some no APK de release. Para desligar,
mude `usarDevicePreview` para `false` em `lib/main.dart`.

Este projeto usa o `device_preview` 1.3.x (pede Flutter 3.32 ou mais novo).
A versão 3.0 do pacote mudou o jeito de usar: se um dia atualizar, o
`DevicePreview(builder: ...)` do `main.dart` vira só `DevicePreview.enable();`
antes do `runApp`, e saem as linhas `locale` e `builder` do `app.dart`.

## Estrutura

```
lib/
  main.dart, app.dart
  core/        tema, breakpoints e validadores
  data/        conteúdos, questões, vídeos e palavras do jogo
  models/      Perfil e SimuladoConfig
  state/       AppController (dados + shared_preferences) e AppScope
  routes/      todas as rotas do app
  presentation/
    widgets/   cartões e layouts adaptativos reutilizáveis
    pages/     uma pasta por tela
test/          testes da lógica (flutter test)
```

## Por onde estudar o código

Uma ordem que ajuda a entender o app, com uma pergunta para cada parte:

1. `main.dart` → por que o `await controller.carregar()` vem antes do `runApp`?
2. `routes/app_routes.dart` → o que acontece se abrir `/conteudo` sem mandar um `Conteudo`?
3. `pages/shell/main_shell.dart` → em qual largura o menu sai de baixo e vai para o lado? Por que usar `LayoutBuilder` e não `MediaQuery` aqui?
4. `widgets/layout_adaptativo.dart` → como a `GradeAdaptativa` decide quantas colunas usar?
5. `pages/perfil/editar_perfil_page.dart` → quem chama os `validator`? Como o perfil novo chega na tela de Perfil?
6. `pages/jogo/jogo_page.dart` → por que os `Timer` são cancelados no `dispose`?
7. `state/app_controller.dart` → o que faz a tela Início mudar sozinha quando você acerta uma questão?
