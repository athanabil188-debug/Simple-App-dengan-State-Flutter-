import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/todo_provider.dart';
import '../screens/detail_screen.dart';

class TodoTile extends StatelessWidget {
  final int index;
  final String title;
  final bool isDone;

  const TodoTile({
    super.key,
    required this.index,
    required this.title,
    required this.isDone,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Checkbox(
        value: isDone,
        onChanged: (_) {
          context.read<TodoProvider>().toggleTodo(index);
        },
      ),
      title: Text(
        title,
        style: TextStyle(
          decoration: isDone ? TextDecoration.lineThrough : null,
        ),
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailScreen(title: title, isDone: isDone),
          ),
        );
      },
      trailing: IconButton(
        icon: const Icon(Icons.delete, color: Colors.red),
        onPressed: () {
          context.read<TodoProvider>().removeTodo(index);
        },
      ),
    );
  }
}
