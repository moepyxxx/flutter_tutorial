import 'package:flutter/material.dart';

class Todo {
  Todo({required this.title, this.isDone = false});
  final String title;
  bool isDone;
}

class TodoProvider with ChangeNotifier {
  final List<Todo> _todos = [
    Todo(title: "Providerの学習", isDone: true),
    Todo(title: "状態管理を理解する", isDone: false),
  ];

  List<Todo> get todos => _todos;

  void addTodo(String title) {
    if (title.isEmpty) return;
    _todos.add(Todo(title: title));
    notifyListeners();
  }

  void toggleTodoStatue(int index) {
    _todos[index].isDone = !_todos[index].isDone;
    notifyListeners();
  }

  void deleteTodo(int index) {
    _todos.removeAt(index);
    notifyListeners();
  }
}
