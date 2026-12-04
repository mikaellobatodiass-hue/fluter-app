# PawCare – Gestão Pet (Trabalho V2)

Projeto Flutter para demonstração acadêmica. Os dados são mantidos em memória (mockados), sem API ou banco de dados.

## Funcionalidades
- Dashboard com indicadores e atalhos.
- Cadastro, listagem, pesquisa e filtro de animais.
- Detalhes, edição e exclusão de animais (CRUD).
- Catálogo de serviços com preços ilustrativos.
- Criação, edição e cancelamento de agendamentos.
- Navegação inferior entre Início, Animais, Serviços e Agenda.
- Formulários com validação básica.

## Executar
No terminal, dentro da pasta `pawcare`:

```bash
flutter pub get
flutter run -d chrome
```

## Prévia mobile no VS Code

As extensões Flutter e Mobile Preview são recomendadas em `.vscode/extensions.json`.
Para abrir o app em um perfil de celular dentro do VS Code:

1. Inicie o servidor web do Flutter:

   ```bash
   flutter run -d web-server --web-hostname 127.0.0.1 --web-port 8080
   ```

2. No VS Code, abra a paleta de comandos (`Ctrl+Shift+P`) e escolha
   `Mobile Preview: Open Mobile Preview`.
3. Informe `http://127.0.0.1:8080` e selecione um dispositivo.

Esta prévia mostra a versão web em uma tela de dimensões móveis; não é um
emulador Android nem substitui testes em um aparelho real.

Para analisar o código:

```bash
flutter analyze
```

Os registros de exemplo são reiniciados quando o aplicativo é fechado/recarregado, pois não há persistência em banco de dados.
