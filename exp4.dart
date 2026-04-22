// EXPERIMENT 4: Icons, Images, Charts, Drawer
// Uses: Drawer, Icon, Image.network, LinearProgressIndicator (as chart)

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
    {'title': 'Complete assignment', 'done': true},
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
    double progress = _todos.isEmpty ? 0 : done / _todos.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo App', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        // ICON in AppBar
        actions: [const Padding(padding: EdgeInsets.only(right: 16), child: Icon(Icons.task_alt, color: Colors.white))],
      ),

      // DRAWER
      drawer: Drawer(
        child: ListView(children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFF6C63FF)),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // IMAGE (network)
              const CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?img=3'),
              ),
              const SizedBox(height: 10),
              const Text('Hello, User!', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
              Text('$done of ${_todos.length} done', style: const TextStyle(color: Colors.white70)),
            ]),
          ),
          ListTile(leading: const Icon(Icons.home), title: const Text('Home'), onTap: () => Navigator.pop(context)),
          ListTile(leading: const Icon(Icons.info_outline), title: const Text('About'), onTap: () => Navigator.pop(context)),
        ]),
      ),

      body: Column(
        children: [
          // CHART — Progress bar showing task completion
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    const Icon(Icons.bar_chart, color: Color(0xFF6C63FF)),  // ICON
                    const SizedBox(width: 8),
                    const Text('Progress Chart', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  ]),
                  const SizedBox(height: 12),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    const Text('Completed'),
                    Text('${(progress * 100).toInt()}%', style: const TextStyle(fontWeight: FontWeight.bold)),
                  ]),
                  const SizedBox(height: 6),
                  // LINEAR PROGRESS as chart
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: progress,
                      minHeight: 16,
                      backgroundColor: Colors.grey.shade200,
                      color: const Color(0xFF6C63FF),
                    ),
                  ),
                  const SizedBox(height: 10),
                  // IMAGE (asset-free, uses network)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      'https://images.unsplash.com/photo-1484480974693-6ca0a78fb36b?w=400&h=100&fit=crop',
                      height: 70, width: double.infinity, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => const SizedBox(),
                    ),
                  ),
                ]),
              ),
            ),
          ),

          // Input Row
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    hintText: 'Add a task...',
                    prefixIcon: const Icon(Icons.edit),   // ICON
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton.icon(
                onPressed: _add,
                icon: const Icon(Icons.add),              // ICON
                label: const Text('Add'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6C63FF),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ]),
          ),
          const SizedBox(height: 8),

          Expanded(
            child: ListView.builder(
              itemCount: _todos.length,
              itemBuilder: (context, i) => Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                child: ListTile(
                  leading: Icon(                          // ICON (dynamic)
                    _todos[i]['done'] ? Icons.check_circle : Icons.radio_button_unchecked,
                    color: _todos[i]['done'] ? Colors.green : Colors.grey,
                  ),
                  title: Text(_todos[i]['title'],
                      style: TextStyle(
                        decoration: _todos[i]['done'] ? TextDecoration.lineThrough : null,
                        color: _todos[i]['done'] ? Colors.grey : Colors.black,
                      )),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),  // ICON
                    onPressed: () => setState(() => _todos.removeAt(i)),
                  ),
                  onTap: () => setState(() => _todos[i]['done'] = !_todos[i]['done']),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}