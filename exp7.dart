// EXPERIMENT 7: Flutter + Firebase Firestore
// Stores and fetches todo tasks from Firebase in real-time

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData(colorSchemeSeed: const Color(0xFF6C63FF), useMaterial3: true),
    home: const TodoScreen(),
  ));
}

class TodoScreen extends StatefulWidget {
  const TodoScreen({super.key});
  @override
  State<TodoScreen> createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {
  final _controller = TextEditingController();
  final _db = FirebaseFirestore.instance.collection('todos');

  // ADD task to Firestore
  void _add() {
    if (_controller.text.trim().isEmpty) return;
    _db.add({'title': _controller.text.trim(), 'done': false, 'createdAt': Timestamp.now()});
    _controller.clear();
  }

  // TOGGLE done field in Firestore
  void _toggle(DocumentSnapshot doc) {
    _db.doc(doc.id).update({'done': !doc['done']});
  }

  // DELETE doc from Firestore
  void _delete(String id) {
    _db.doc(id).delete();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Firebase Todo', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        actions: [const Padding(padding: EdgeInsets.only(right: 16), child: Icon(Icons.cloud_done))],
      ),
      body: Column(children: [
        // Input Row
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(children: [
            Expanded(
              child: TextField(
                controller: _controller,
                decoration: InputDecoration(
                  hintText: 'Add a task...',
                  prefixIcon: const Icon(Icons.edit),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton.icon(
              onPressed: _add,
              icon: const Icon(Icons.add),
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

        // Real-time StreamBuilder from Firestore
        Expanded(
          child: StreamBuilder<QuerySnapshot>(
            stream: _db.orderBy('createdAt', descending: true).snapshots(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                return const Center(child: Text('No tasks yet! Add one above.', style: TextStyle(color: Colors.grey)));
              }
              final docs = snapshot.data!.docs;
              return ListView.builder(
                itemCount: docs.length,
                itemBuilder: (context, i) {
                  final doc = docs[i];
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    child: ListTile(
                      leading: Checkbox(
                        value: doc['done'],
                        activeColor: const Color(0xFF6C63FF),
                        onChanged: (_) => _toggle(doc),
                      ),
                      title: Text(
                        doc['title'],
                        style: TextStyle(
                          decoration: doc['done'] ? TextDecoration.lineThrough : null,
                          color: doc['done'] ? Colors.grey : Colors.black,
                        ),
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => _delete(doc.id),
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ]),
    );
  }
}