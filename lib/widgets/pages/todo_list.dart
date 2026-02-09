import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_app/provider/todo_provider.dart';

class TodoList extends StatelessWidget {
  const TodoList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: context.watch<TodoProvider>().controller,
                  decoration: InputDecoration(hintText: "Ajouter"),
                ),
              ),
              IconButton(
                onPressed: () {
                  FocusScope.of(context).requestFocus(FocusNode());
                  context.read<TodoProvider>().add();
                },
                icon: Icon(Icons.send),
              ),
            ],
          ),
        ),
        Divider(),
        Expanded(
          child: ListView.separated(
            itemBuilder: (context, index) {
              final String string = context.watch<TodoProvider>().todos[index];

              return ListTile(
                title: Text(string),
                trailing: IconButton(
                  onPressed: (() =>
                      context.read<TodoProvider>().remove(string)),
                  icon: Icon(Icons.delete, color: Colors.red,),
                ),
              );
            },
            separatorBuilder: (context, index) => Divider(),
            itemCount: context.watch<TodoProvider>().todos.length,
          ),
        ),
      ],
    );
  }
}
