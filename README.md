# Future Planning

Aplicativo de tarefas feito em Flutter. Permite criar conta, fazer login e organizar tarefas do dia a dia com data e status de conclusão.

## Funcionalidades

- Cadastro e login com e-mail e senha
- Criar, editar e excluir tarefas
- Marcar tarefas como concluídas
- Definir data para cada tarefa
- Lista ordenada: pendentes primeiro, depois concluídas (ordem alfabética em cada grupo)
- Dados salvos na nuvem por usuário

## Tecnologias

- Flutter / Dart
- Firebase Authentication
- Cloud Firestore

## Como rodar

```bash
flutter pub get
flutter run
```

Para web:

```bash
flutter run -d edge
```

## Configuração do Firebase

O projeto usa o Firebase do Google. Antes de rodar, confira se estes itens estão ativos no console:

1. **Authentication** com login por e-mail e senha
2. **Firestore Database** com o banco `futureplanning`
3. Regras de segurança publicadas (arquivo `firestore.rules`)

As credenciais do projeto ficam em `lib/firebase_options.dart`, gerado pelo FlutterFire CLI.

Para vincular outro projeto Firebase:

```bash
flutterfire configure
```

O ID do banco Firestore usado pelo app está em `lib/services/firestore_service.dart`.

## Estrutura

```
lib/
  screens/       telas do app
  services/      autenticação e acesso ao Firestore
  models/        modelo de tarefa
  widgets/       componentes reutilizáveis
  core/theme/    cores e tema visual
```

## Onde ficam os dados

- **Usuários:** Firebase → Authentication → Users
- **Tarefas:** Firestore → banco `futureplanning` → coleção `tasks`
