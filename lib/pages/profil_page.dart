import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import '../widgets/foto_profil_uploader.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  Future<void> _editNama(BuildContext context, String namaLama) async {
    final namaBaru = await showDialog<String>(
      context: context,
      builder: (_) => EditNamaDialog(namaLama: namaLama),
    );

    if (!context.mounted || namaBaru == null || namaBaru.isEmpty) {
      return;
    }

    try {
      await AuthService().updateNama(namaBaru);
    } on AuthException catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.pesan)));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil Saya')),
      body: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.userChanges(),
        builder: (context, snap) {
          final user = snap.data;

          if (user == null) {
            return const SizedBox.shrink();
          }

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Center(child: FotoProfilUploader(user: user)),
              const SizedBox(height: 16),
              ListTile(
                leading: const Icon(Icons.badge_outlined),
                title: Text(user.displayName ?? '-'),
                subtitle: const Text('Nama'),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => _editNama(context, user.displayName ?? ''),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.email_outlined),
                title: Text(user.email ?? '-'),
                subtitle: Text(
                  user.emailVerified ? 'Terverifikasi' : 'Belum terverifikasi',
                ),
              ),
              ListTile(
                leading: const Icon(Icons.login),
                title: Text(
                  user.providerData.map((p) => p.providerId).join(', '),
                ),
                subtitle: const Text('Metode login'),
              ),
            ],
          );
        },
      ),
    );
  }
}

class EditNamaDialog extends StatefulWidget {
  final String namaLama;

  const EditNamaDialog({super.key, required this.namaLama});

  @override
  State<EditNamaDialog> createState() => _EditNamaDialogState();
}

class _EditNamaDialogState extends State<EditNamaDialog> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.namaLama);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Edit Nama'),
      content: TextField(
        controller: _controller,
        autofocus: true,
        decoration: const InputDecoration(labelText: 'Nama baru'),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Batal'),
        ),
        FilledButton(
          onPressed: () {
            Navigator.pop(context, _controller.text.trim());
          },
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
