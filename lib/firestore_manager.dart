import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

class FirestoreManager {
  FirestoreManager._privateConstructor();
  static final FirestoreManager instance = FirestoreManager._privateConstructor();

  Future<void> initFirestore() async{
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    collectionRef = FirebaseFirestore.instance.collection('todos');
    print('Firebase initialized');
  }

  late CollectionReference<Map<String, dynamic>> collectionRef;

  Future<List<Map<String, dynamic>>> fetchTodoItems() async {
    var querySnapshot = await collectionRef.get();
    List<Map<String, dynamic>> todos = [];
    for(var doc in querySnapshot.docs) {
      Map<String, dynamic> item = doc.data();
      item['id'] = doc.id;
      todos.add(item);
    }
    return todos;
  }

  Future<void> addTodoItem(String title) async{
    await collectionRef.add({
      'title': title,
      'completed': false});
  }
  Future<void> changeTaskStatus(String id,bool completed) async{
  await collectionRef.doc(id).update({'completed': completed});

  }
  Future<void> DeleteTodoItem(String id) async{
    await collectionRef.doc(id).delete();
  }
}