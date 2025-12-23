import 'package:flutter/cupertino.dart';

import '../model/todo_model.dart';
import '../service/todo_service.dart';

class TodoProvider extends ChangeNotifier
{
  ApiService apiService = ApiService();
  List<Todo> todoList = [];
  bool isLoading = false;

  Future<void> getTodo()
  async {
    isLoading = true;
    notifyListeners();

    todoList = await apiService.fetchApi();
    notifyListeners();

    isLoading=false;
    notifyListeners();
  }

  void deleteTodo(int id)
  {
    for(int i=0; i<todoList.length; i++)
      {
        if(todoList[i].id==id)
          {
            todoList.removeAt(i);
            break;
          }
      }
  }

  void status(Todo todo)
  {
    todo.completed = !todo.completed;
    notifyListeners();
  }
}