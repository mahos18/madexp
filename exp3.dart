// EXPERIMENT 3: Layout Widgets
// Widgets: Column, Row, Stack, Container, Expanded, Padding, SizedBox, Card, Wrap

import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: const Color(0xFF6C63FF), useMaterial3: true),
      home: const TodoScreen(),
    ));

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});
  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final _controller = TextEditingController();
  final _todos = <Map<String, dynamic>>[
    {'title': 'Buy groceries', 'done': false},
    {'title': 'Complete assignment', 'done': false},
    {'title': 'Go for a walk', 'done': true},
  ];

  void _add() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      _todos.add({'title': _controller.text.trim(), 'done': false});
      _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    int done = _todos.where((t) => t['done'] == true).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo App', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
      ),

      body: Column(                          // LAYOUT: Column (vertical stack)
        children: [

          // LAYOUT: Stack (overlapping widgets for stats banner)
          Stack(
            children: [
              Container(
                width: double.infinity,
                color: const Color(0xFF6C63FF),
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                child: Row(                  // LAYOUT: Row (horizontal)
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _statBox('Total', '${_todos.length}'),
                    _statBox('Done', '$done'),
                    _statBox('Pending', '${_todos.length - done}'),
                  ],
                ),
              ),
            ],
          ),

          // LAYOUT: Padding around input row
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(                      // LAYOUT: Row
              children: [
                Expanded(                    // LAYOUT: Expanded (fills remaining space)
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: 'Add a task...',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 8),   // LAYOUT: SizedBox (spacing)
                ElevatedButton(
                  onPressed: _add,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Add'),
                ),
              ],
            ),
          ),

          // LAYOUT: Expanded (takes all remaining vertical space)
          Expanded(
            child: ListView.builder(
              itemCount: _todos.length,
              itemBuilder: (context, i) => Card(    // LAYOUT: Card
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: ListTile(
                  leading: Checkbox(
                    value: _todos[i]['done'],
                    onChanged: (v) => setState(() => _todos[i]['done'] = v),
                  ),
                  title: Text(
                    _todos[i]['title'],
                    style: TextStyle(
                      decoration: _todos[i]['done'] ? TextDecoration.lineThrough : null,
                      color: _todos[i]['done'] ? Colors.grey : Colors.black,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => setState(() => _todos.removeAt(i)),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // LAYOUT: Container used as styled box
  Widget _statBox(String label, String value) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white24,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(                        // LAYOUT: Column inside container
          children: [
            Text(value, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
          ],
        ),
      );
}