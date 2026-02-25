

import 'package:flutter/cupertino.dart';

import 'Todo.dart';
import 'TodoRepository.dart';

class TodoViewModel extends ChangeNotifier {
  List<Todo> _todos = [];
  List<Todo> get todos => _todos;


  final TodoRepository repo = TodoRepository();

  int get totalTodos => _todos.length;
  int get completedTodos => _todos.where((todo) => todo.isDone).length;
  int get pendingTodos => _todos.where((todo) => !todo.isDone).length;


  TodoViewModel(){
    _init();
  }

  Future<void> _init() async {
    final allLoadedTodo = await repo.loadTodos();
    _todos.addAll(allLoadedTodo);
    notifyListeners();
  }


  void addTodo(String title) {
    final todo = Todo(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      isDone: false
    );
    _todos.add(todo);
    notifyListeners();
    repo.saveTodos(_todos);
  }

  void removeTodo(String id) {
    _todos.removeWhere((todo) => todo.id == id);
    notifyListeners();
      repo.saveTodos(_todos);
  }

  void toggleTodoStatus(String id) {
    // final index=_todos.indexWhere((todo) => todo.id == id);
    // final todo = _todos[index];

    // _todos[index] = Todo(
    //   id: todo.id,
    //   title: todo.title,
    //   isDone: !todo.isDone,
    // );

    for( int i=0; i<_todos.length; i++){
      final todo = _todos[i];

      if(todo.id==id){
          _todos[i] = Todo(
            id: todo.id,
            title: todo.title,
            isDone: true,
          );
        }else{
        _todos[i] = Todo(
          id: todo.id,
          title: todo.title,
          isDone: false,
        );
        }

    }

       notifyListeners();
      repo.saveTodos(_todos);
  }
}