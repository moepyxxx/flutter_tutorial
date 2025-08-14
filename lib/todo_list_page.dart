import 'package:flutter/material.dart';
import 'package:flutter_tutorial/todo_detail_page.dart';

class Todo {
  Todo({required this.title, required this.isDone});
  final String title;
  bool isDone;
}

class TodoListPage extends StatefulWidget {
  const TodoListPage({super.key});

  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  final List<Todo> todos = [
    Todo(title: "チュートリアルの完遂", isDone: true),
    Todo(title: "本を一冊読む", isDone: false),
    Todo(title: "自作アプリを試しに作る", isDone: false),
  ];

  void _toggleTodoStatue(int index) {
    setState(() => todos[index].isDone = !todos[index].isDone);
  }

  void _addTodo(String title) {
    if (title.isNotEmpty) {
      setState(() => todos.add(Todo(title: title, isDone: false)));
    }
  }

  Future<void> _displayAddDialog() async {
    final TextEditingController textEditingController = TextEditingController();

    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('新しいTodoを作成'),
          content: TextField(
            controller: textEditingController,
            decoration: const InputDecoration(hintText: "タスク名を入力"),
            autofocus: true,
          ),
          actions: <Widget>[
            TextButton(
              child: const Text("キャンセル"),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            ElevatedButton(
              onPressed: () {
                _addTodo(textEditingController.text);
                Navigator.pop(context);
              },
              child: const Text("追加"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Todo List")),
      body: ListView.builder(
        itemCount: todos.length,
        itemBuilder: (context, index) {
          return Dismissible(
            key: UniqueKey(),
            onDismissed: (direction) {
              setState(() => todos.removeAt(index));
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text("Todoを削除しました")));
            },
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              child: const Icon(Icons.delete, color: Colors.white),
            ),

            child: ListTile(
              leading: GestureDetector(
                onTap: () {
                  _toggleTodoStatue(index);
                },
                child: Icon(
                  todos[index].isDone
                      ? Icons.check_box
                      : Icons.check_box_outline_blank,
                ),
              ),
              title: Text(todos[index].title),
              onTap: () {
                print("tap!");
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TodoDetailPage(todo: todos[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _displayAddDialog,
        tooltip: "新しいTodoを追加",
        child: const Icon(Icons.add),
      ),
    );
  }
}
