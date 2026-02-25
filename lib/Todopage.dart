import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'TodoViewModel.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {

  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm=context.watch<TodoViewModel>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Test Todo List'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [

              Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        decoration: const InputDecoration(
                          hintText: 'Enter a new todo',
                        ),
                      ),
                    ),

                    ElevatedButton(
                      onPressed: () {
                        String newTodo = _controller.text.toString();
                        if (newTodo.isNotEmpty) {
                          vm.addTodo(newTodo);
                        }
                        _controller.clear();
                      },
                      child: const Text('Add'),
                    ),

                  ],
              ),

             SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Text('Total: ${vm.totalTodos}'),
                Text('Completed: ${vm.completedTodos}'),
                Text('Pending: ${vm.pendingTodos}'),
              ],
            ),

            Expanded(
              child: ListView.builder(
                itemCount: vm.todos.length,
                itemBuilder: (context, index) {
                  final todo = vm.todos[index];
                  return ListTile(
                    title: Text(todo.title),

                    leading: Checkbox(
                      value: todo.isDone,
                      onChanged: (_) => vm.toggleTodoStatus(todo.id),
                    ),

                    trailing: IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () => vm.removeTodo(todo.id),
                    ),
                  );
                },
              ),
            )

          ],
        ),
      )
    );
  }
}