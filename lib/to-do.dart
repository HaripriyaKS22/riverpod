import 'package:flutter/material.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TextEditingController _controller = TextEditingController();

  List<Map<String, dynamic>> todos = [];

  void _addTodo() {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      todos.add({
        "title": _controller.text.trim(),
        "completed": false,
      });
    });

    _controller.clear();
  }

  void _toggleTodo(int index) {
    setState(() {
      todos[index]["completed"] = !todos[index]["completed"];
    });
  }

  void _deleteTodo(int index) {
    setState(() {
      todos.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("To-Do List"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // INPUT
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "Enter a task",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: _addTodo,
                  child: const Icon(Icons.add),
                )
              ],
            ),
          ),

          // LIST
          Expanded(
            child: todos.isEmpty
                ? const Center(child: Text("No tasks added"))
                : ListView.builder(
                    itemCount: todos.length,
                    itemBuilder: (context, index) {
                      final todo = todos[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 6),
                        child: ListTile(
                          leading: Checkbox(
                            value: todo["completed"],
                            onChanged: (_) => _toggleTodo(index),
                          ),
                          title: Text(
                            todo["title"],
                            style: TextStyle(
                              decoration: todo["completed"]
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                            ),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _deleteTodo(index),
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
