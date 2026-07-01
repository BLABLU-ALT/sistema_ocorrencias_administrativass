# Sistema de Ocorrencias Administrativas

Projeto Flutter simples para controle de ocorrencias administrativas.

O sistema permite cadastrar, listar, visualizar, editar e excluir ocorrencias administrativas usando uma lista em memoria.

Arquivos principais:

- `lib/main.dart`
- `lib/modelo/ocorrencia.dart`
- `lib/dados/banco.dart`
- `lib/telas/`
- `DOCUMENTACAO.md`
- `ROTEIRO_APRESENTACAO.md`

Para executar:

```bash
flutter pub get
flutter run -d chrome
```

No Windows, tambem da para abrir o arquivo `executar.bat`.

## Executar pelo terminal do VS Code

Abra esta pasta no VS Code:

```bash
C:\Users\duarte.jeziel\Downloads\sistema_ocorrencias_administrativas-main\sistema_ocorrencias_administrativas-main
```

Feche qualquer terminal antigo do VS Code, abra um terminal novo e execute:

```bash
flutter pub get
flutter run -d chrome
```

Se aparecer o erro `detected dubious ownership` no Flutter SDK, execute uma vez:

```bash
corrigir_git_flutter.bat
```

Depois feche o terminal antigo do VS Code e abra outro.

Tambem foram criadas tarefas prontas em `Terminal > Run Task`:

- `Flutter: pub get`
- `Flutter: analyze`
- `Flutter: test`
- `Flutter: run Chrome`

O arquivo `executar.bat` usa o Flutter instalado no Windows ou, se ele nao
existir, o Flutter portatil em `C:\Users\duarte.jeziel\Documents\Codex\flutter-sdk`.
Ele tambem usa caches locais em `C:\Users\duarte.jeziel\Documents\Codex` para
evitar erro de permissao no `AppData` e no `AppData\Local`.

Para executar em Android, tambem sera necessario instalar/configurar Android
Studio, Java/JDK e um emulador ou celular conectado.

Nesta maquina, o caminho mais simples e executar pelo navegador, porque o Chrome
ja esta instalado.
