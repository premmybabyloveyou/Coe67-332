import 'package:flutter/material.dart';

import '../config.dart';
import '../models/book.dart'; // ปรับ path ให้ตรงกับตำแหน่งจริงของ Book
import 'add_screen.dart';
import 'detail_screen.dart';

/// Home: shows the reading log.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Book> _books = [];

  Future<void> _openAddScreen() async {
    final added = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted || added == null) return;
    setState(() => _books.add(added));
  }

  Future<void> _openDetailScreen(Book book) async {
    final finished = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => DetailScreen(book: book)),
    );
    if (!mounted || finished != true) return;
    setState(() => book.finished = true);
  }
  
  @override
  Widget build(BuildContext context) {
    final doneCount = _books.where((b) => b.finished).length;

    return Scaffold(
      appBar: AppBar(title: Text('บันทึกการอ่าน · $studentId')),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddScreen,
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text('อ่านจบ $doneCount/${_books.length} เล่ม'),
          ),
          Expanded(
            child: _books.isEmpty
                ? const Center(child: Text('ยังไม่มีหนังสือ'))
                : ListView.builder(
                    itemCount: _books.length,
                    itemBuilder: (context, index) {
                      final book = _books[index];
                      return InkWell(
                        onTap: () => _openDetailScreen(book),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(child: Text('${book.pages}')),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  book.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    decoration: book.finished
                                        ? TextDecoration.lineThrough
                                        : null,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                book.finished
                                    ? Icons.check_circle
                                    : Icons.menu_book,
                              ),
                            ],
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