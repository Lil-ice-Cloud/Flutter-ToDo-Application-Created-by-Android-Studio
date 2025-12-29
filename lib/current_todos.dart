import 'package:flutter/material.dart';


class CurrentTodos extends StatelessWidget {
  const CurrentTodos({
    super.key,
    required this.todoList,
    required this.changeTodoStatus,
    required this.deleteTodo,
  });
  final List<Map<String, dynamic>> todoList;
  final Function(String, bool) changeTodoStatus;
  final Function(String) deleteTodo;


  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.builder(
        itemCount: todoList.length,
        itemBuilder: (context, index) {
          return Padding(
              padding: EdgeInsets.all(10),
          child: Row(
            children: [
              Checkbox(
                value: todoList![index]['completed'] as bool,
                onChanged: (newValue) {
                  changeTodoStatus(
                      todoList![index]['id'] as String,
                      newValue!,
                  );
                },
                activeColor: Colors.deepOrange,
                checkColor: Colors.white,
              ),
              Text(
                todoList![index]['title'],
                style: TextStyle(
                  fontSize: 18, color: Colors.white,
                  decoration: todoList![index]['completed'] as bool
                  ? TextDecoration.lineThrough
                  : TextDecoration.none,
                  decorationColor: Colors.redAccent,
                  decorationThickness: 2.5,
                ),
              ),
              IconButton.outlined(
                onPressed: () {
                  deleteTodo(todoList![index]['id'] as String);
                },
                icon: Icon(Icons.delete),
              ),
            ],
           ),
          );
        },
      ),
    );
  }
}