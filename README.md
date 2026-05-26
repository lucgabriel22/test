# SOS Cidade

Aplicativo protótipo para registro de problemas urbanos (buracos, iluminação, vazamentos, etc.).

## Stack

- **Flutter** (Android)
- **Provider** — gerenciamento de estado
- **SQLite** (`sqflite`) — persistência local

## Como executar

```bash
cd sos_cidade
flutter create . --platforms=android
flutter pub get
flutter run
```

> Se o projeto foi clonado sem pastas geradas pelo Flutter, o comando `flutter create . --platforms=android` recria ícones e arquivos Gradle sem apagar seu código em `lib/`.

Requisitos: Flutter SDK 3.2+, emulador ou dispositivo Android conectado.

## Funcionalidades

### Dashboard
- Cabeçalho com nome do app, data/hora em tempo real e total de chamados
- Cards: abertos, em andamento, concluídos, críticos
- Alerta visual quando há mais de 5 chamados críticos
- Lista ordenada (prioridade alta/crítica no topo)
- Pull-to-refresh

### Cadastro / edição
- Campos: título, descrição, categoria, prioridade, bairro, responsável, data, status
- Validações: título único, descrição e bairro obrigatórios
- Chamados concluídos não podem ser editados
- Tempo desde abertura calculado automaticamente

## Estrutura

```
lib/
├── core/          # database, constants, utils
├── domain/        # models
├── data/          # repository, seed
└── presentation/  # providers, screens, widgets
```

## Dados iniciais

Na primeira execução, o app insere chamados de demonstração no SQLite para facilitar a apresentação.
