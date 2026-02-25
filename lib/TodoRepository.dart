
import 'package:shared_preferences/shared_preferences.dart';

import 'Todo.dart';

class TodoRepository{


    static const String storageKey = 'todos';

    Future<void> saveTodos(List<Todo> todos) async {
      final prefs = await SharedPreferences.getInstance();

      List<String> jsonList = todos.map((todo) => todo.tojson()).toList();
      await prefs.setStringList(storageKey, jsonList);
    }

    Future<List<Todo>> loadTodos() async {
      final prefs = await SharedPreferences.getInstance();
      List<String>? jsonList = prefs.getStringList(storageKey);

      if (jsonList != null) {
        return jsonList.map((json) => Todo.fromjson(json)).toList();
      }
      return [];
    }

}