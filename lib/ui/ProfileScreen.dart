import 'package:flutter/material.dart';
import 'package:module/models/user.dart';
import 'package:module/provider/auth_provider.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late String name, email, phone, username;
  bool _editing = false;

  @override
  void initState() {
    super.initState();
    final user = Provider.of<AuthProvider>(context, listen: false).user;
    if (user != null) {
      name = user.name;
      email = user.email;
      phone = user.phone;
      username = user.username;
    } else {
      name = '';
      email = '';
      phone = '';
      username = '';
    }
  }

  void _save() async {
    if (!_formKey.currentState!.validate()) return;
    _formKey.currentState!.save();
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final updated = UserModel(
      name: name,
      email: email,
      phone: phone,
      username: username,
      password: auth.user?.password ?? '',
    );
    final ok = await auth.updateProfile(updated);
    if (ok) {
      setState(() => _editing = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Profile updated')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final user = auth.user;
    if (user == null)
      return const Scaffold(body: Center(child: Text('No user')));
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        actions: [
          IconButton(
            onPressed: () => setState(() => _editing = !_editing),
            icon: const Icon(Icons.edit),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                initialValue: name,
                enabled: _editing,
                decoration: const InputDecoration(labelText: 'Name'),
                onSaved: (v) => name = v ?? '',
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Enter name' : null,
              ),
              TextFormField(
                initialValue: email,
                enabled: _editing,
                decoration: const InputDecoration(labelText: 'Email'),
                onSaved: (v) => email = v ?? '',
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Enter email' : null,
              ),
              TextFormField(
                initialValue: phone,
                enabled: _editing,
                decoration: const InputDecoration(labelText: 'Phone'),
                onSaved: (v) => phone = v ?? '',
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Enter phone' : null,
              ),
              const SizedBox(height: 20),
              if (_editing)
                ElevatedButton(onPressed: _save, child: const Text('Save')),
            ],
          ),
        ),
      ),
    );
  }
}
