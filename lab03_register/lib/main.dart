import 'package:flutter/material.dart';
import 'validators.dart';

void main() {
  runApp(const RegisterApp());
}

class RegisterApp extends StatelessWidget {
  const RegisterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab L3 Registration',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const RegisterPage(),
    );
  }
}

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _id = TextEditingController();
  final _email = TextEditingController();
  final _year = TextEditingController();
  int _count = 0; // registrations so far

  @override
  void dispose() {
    for (final c in [_name, _id, _email, _year]) {
      c.dispose();
    }
    super.dispose();
  }

  void _register() {
    final form = _formKey.currentState;
    if (form == null || !form.validate()) {
      return;
    }

    final registeredName = _name.text.trim();
    final registeredId = _id.text.trim();

    setState(() {
      _count++;
    });

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text('Registered: $registeredName ($registeredId)')),
      );

    _name.clear();
    _id.clear();
    _email.clear();
    _year.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // เปลี่ยน 6612345 เป็นรหัสนักศึกษาของคุณ (ต้องคงคำว่า Lab L3 ไว้เพื่อให้ผ่าน test)
        title: const Text('67122382 · Lab L3'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Name'),
              validator: validateName,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _id,
              decoration: const InputDecoration(labelText: 'Student ID'),
              keyboardType: TextInputType.number,
              validator: validateStudentId,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _email,
              decoration: const InputDecoration(labelText: 'Email'),
              keyboardType: TextInputType.emailAddress,
              validator: validateEmail,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _year,
              decoration: const InputDecoration(labelText: 'Year'),
              keyboardType: TextInputType.number,
              validator: validateYear,
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _register,
              child: const Text('Register'),
            ),
            const SizedBox(height: 16),
            Text('Registered: $_count'),
          ],
        ),
      ),
    );
  }
}