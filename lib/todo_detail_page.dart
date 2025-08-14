import 'package:flutter/material.dart';
import 'package:flutter_tutorial/todo_list_page.dart';

class TodoDetailPage extends StatelessWidget {
  final Todo todo;

  const TodoDetailPage({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(todo.title)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('タスクの整理:', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 20),
            Text(todo.title, style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 20),
            Text(
              '状態: ${todo.isDone ? '完了' : '未完了'}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
      ),
    );
  }
}
