import 'package:flutter/material.dart';
import '../models/book.dart';
import '../validators.dart';

/// Add: a Form with two fields (title, pages) that use lib/validators.dart.
class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _pagesCtrl = TextEditingController();
  bool _canSave = false;

  @override
  void dispose() {
    _titleCtrl.dispose();
    _pagesCtrl.dispose();
    super.dispose();
  }

  void _syncValidState() {
    final valid = _formKey.currentState?.validate() ?? false;
    if (valid != _canSave) {
      setState(() => _canSave = valid);
    }
  }

  void _onSave() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final title = _titleCtrl.text.trim();
    final pages = int.parse(_pagesCtrl.text.trim());
    Navigator.pop(context, Book(title, pages));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('เพิ่มหนังสือ')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          onChanged: _syncValidState,
          child: Column(
            children: [
              TextFormField(
                controller: _titleCtrl,
                decoration: const InputDecoration(labelText: 'ชื่อหนังสือ'),
                validator: validateTitle,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _pagesCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'จำนวนหน้า'),
                validator: validatePages,
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _canSave ? _onSave : null,
                  child: const Text('บันทึก'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}