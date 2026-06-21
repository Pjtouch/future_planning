import 'package:cloud_firestore/cloud_firestore.dart';

String mapFirestoreError(FirebaseException error) {
  switch (error.code) {
    case 'permission-denied':
      return 'Sem permissão para acessar as tarefas.';
    case 'unavailable':
      return 'Serviço temporariamente indisponível.';
    case 'not-found':
      return 'Banco de dados não encontrado.';
    default:
      return 'Erro ao acessar o banco de dados.';
  }
}
