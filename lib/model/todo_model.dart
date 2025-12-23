class Todo {
  final int id;
  final String todo;
  bool completed;

  Todo({required this.id, required this.todo, required this.completed});

  factory Todo.fromJson(Map m1) {
    return Todo(id: m1['id'], todo: m1['todo'], completed: m1['completed']);
  }
}