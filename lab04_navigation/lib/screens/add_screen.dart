import 'package:flutter/material.dart';
import '../models/task.dart';

class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Add - 67122382')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            autofocus: true,
            decoration: const InputDecoration(
              hintText: 'พิมพ์ชื่อ task แล้วกด Enter',
            ),
            onSubmitted: (text) {
              final t = text.trim();
              if (t.isEmpty) return; // อยู่หน้านี้ต่อ
              Navigator.pop(context, Task(t));
            },
          ),
        ),
      );
}