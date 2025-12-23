import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todo/provider/todo_provider.dart';
import 'package:todo/service/login_service.dart';
import 'package:todo/view/todo_detail.dart';

class TodoScreen extends StatefulWidget {

   const TodoScreen({super.key});

  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Provider.of<TodoProvider>(context, listen: false).getTodo();
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TodoProvider>(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.black,
        title: Text(txtUser.text, style: TextStyle(color: Colors.white)),
      ),
      body: provider.isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: provider.todoList.length,
              itemBuilder: (context, index) {
                final todo = provider.todoList[index];
                return Dismissible(
                  key: Key('${todo.id}'),
                  background: Container(
                    alignment: Alignment.centerLeft,
                    color: Colors.red,
                  ),
                  onDismissed: (direction) {
                    provider.deleteTodo(todo.id);
                  },
                  child: ListTile(
                    title: Text(todo.todo),
                    subtitle: Text(
                      todo.completed ? 'Completed' : 'Pending',
                      style: TextStyle(
                        color: todo.completed ? Colors.green : Colors.red,
                      ),
                    ),
                    trailing: GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => TodoDetail(todo: todo),
                          ),
                        );
                      },
                      child: Icon(Icons.arrow_forward_ios),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
