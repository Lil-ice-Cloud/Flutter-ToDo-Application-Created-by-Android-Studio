import 'package:flutter/material.dart';
import 'package:flutter_todo_app/current_todos.dart';
import 'package:flutter_todo_app/firestore_manager.dart';

class MainWidget extends StatefulWidget {
  const MainWidget({super.key});

  @override
  State<MainWidget> createState() => _MainWidgetState();
}

class _MainWidgetState extends State<MainWidget> {
  List<Map<String, dynamic>> todoList = [];
  TextEditingController titleController = TextEditingController();
  final FirestoreManager _fsm = FirestoreManager.instance;

  Future<void> getTodos() async {
    List<Map<String, dynamic>> retrievedItems = await _fsm.fetchTodoItems();

    setState(() {
      todoList = retrievedItems;
    });
     print('Fetched ${todoList.length} items from Firestore');
  }

  Future<void> changeTaskStatus(String id, bool completed) async {
     await _fsm.changeTaskStatus(id, completed);
     await getTodos();
  }
  Future<void> deleteTodo(String id) async {
    await _fsm.DeleteTodoItem(id);
    await getTodos();
  }

  @override
  void initState() {
    getTodos();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter Todo App',
            style: TextStyle(color: Colors.white,
            ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orange, Colors.redAccent, Colors.yellow],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      backgroundColor: const Color(0x981E1F22),
      body: Column(
        children: [
          CurrentTodos(
            todoList: todoList,
            changeTodoStatus: changeTaskStatus,
            deleteTodo: deleteTodo,
          ),
            TextField(
                controller: titleController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(hintText: 'Enter todo title',
                  hintStyle: TextStyle(color: Colors.white,
                  ),
                ),
                ),
            ElevatedButton(
                onPressed: () async {
                  await _fsm.addTodoItem(titleController.text);
                  await getTodos();
                  titleController.clear();
            },
            child: const Text('Add Todo Item',style: TextStyle(color: Colors.deepOrange,),),
            ),
          //border: OutlineInputBorder(),
        ],
      ),
    );
  }
}
