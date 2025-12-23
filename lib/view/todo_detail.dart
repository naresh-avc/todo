import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../model/todo_model.dart';
import '../provider/todo_provider.dart';

class TodoDetail extends StatelessWidget {
  final Todo todo;

  const TodoDetail({super.key, required this.todo});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TodoProvider>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Update Todo')),
      body: Center(
        child: Column(
          spacing: 10,
          children: [
            Text('ID : ${todo.id}'),
            Text('Todo : ${todo.todo}'),

            ElevatedButton(
              onPressed: () {
                provider.status(todo);
              },
              child: Text(
                todo.completed ? 'Mark as Completed' : 'Mark as Pending',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
