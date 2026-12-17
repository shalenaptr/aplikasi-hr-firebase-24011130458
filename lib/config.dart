import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';

const pakaiStorageEmulator = true;
const hostEmulator = 'localhost';

FirebaseStorage storageInstance() {
  if (!pakaiStorageEmulator) return FirebaseStorage.instance;

  final projectId = Firebase.app().options.projectId;
  return FirebaseStorage.instanceFor(bucket: '$projectId.firebasestorage.app');
}

Future<void> siapkanStorage() async {
  if (pakaiStorageEmulator) {
    await storageInstance().useStorageEmulator(hostEmulator, 9199);
  }
}
