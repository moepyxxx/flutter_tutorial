import 'package:flutter/material.dart';
import 'package:flutter_tutorial/todo_detail_page.dart';
import 'package:flutter_tutorial/todo_provider.dart';
import 'package:provider/provider.dart';

class TodoListPage extends StatelessWidget {
  const TodoListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<TodoProvider>(
      builder: (context, todoProvider, child) {
        return Scaffold(
          appBar: AppBar(title: const Text("todo list")),
          body: ListView.builder(
            itemCount: todoProvider.todos.length,
            itemBuilder: (context, index) {
              return Dismissible(
                key: UniqueKey(),
                onDismissed: (_) {
                  Provider.of<TodoProvider>(
                    context,
                    listen: false,
                  ).deleteTodo(index);
                },
                background: Container(color: Colors.red),
                child: ListTile(
                  leading: GestureDetector(
                    onTap: () {
                      Provider.of<TodoProvider>(
                        context,
                        listen: false,
                      ).toggleTodoStatue(index);
                    },
                    child: Icon(
                      todoProvider.todos[index].isDone
                          ? Icons.check_box
                          : Icons.check_box_outline_blank,
                    ),
                  ),
                  title: Text(todoProvider.todos[index].title),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            TodoDetailPage(todo: todoProvider.todos[index]),
                      ),
                    );
                  },
                ),
              );
            },
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              final TextEditingController textFieldController =
                  TextEditingController();

              showDialog(
                context: context, // ここでbuildメソッドのcontextが使える
                builder: (dialogContext) {
                  // ダイアログ専用の新しいcontext
                  return AlertDialog(
                    title: const Text('新しいToDoを追加'),
                    content: TextField(
                      controller: textFieldController,
                      decoration: const InputDecoration(hintText: "タスク名を入力"),
                      autofocus: true,
                    ),
                    actions: <Widget>[
                      TextButton(
                        child: const Text('キャンセル'),
                        onPressed: () {
                          Navigator.pop(dialogContext); // ダイアログを閉じる
                        },
                      ),
                      ElevatedButton(
                        child: const Text('追加'),
                        onPressed: () {
                          // Provider経由でメソッドを呼び出す
                          Provider.of<TodoProvider>(
                            context,
                            listen: false,
                          ).addTodo(textFieldController.text);
                          Navigator.pop(dialogContext); // ダイアログを閉じる
                        },
                      ),
                    ],
                  );
                },
              );
            },
            tooltip: "新しいTodoを追加",
            child: const Icon(Icons.add),
          ),
        );
      },
    );
  }
}
