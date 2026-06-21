import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

const firestoreDatabaseId = 'futureplanning';
FirebaseFirestore getFirestoreInstance() {
  return FirebaseFirestore.instanceFor(
    app: Firebase.app(),
    databaseId: firestoreDatabaseId,
  );
}
