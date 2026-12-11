import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';

class ProfilPage extends StatelessWidget {
  const ProfilPage({super.key});

  Future<void> _editNama(BuildContext context, String namaLama) async {
    final c = TextEditingController(text: namaLama);

    final namaBaru = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Edit Nama'),
        content: TextField(
          controller: c,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Nama baru'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, c.text.trim()),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );

    c.dispose();

    if (namaBaru == null || namaBaru.isEmpty) return;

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

          final foto = user.photoURL;

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Center(
                child: CircleAvatar(
                  radius: 56,
                  backgroundImage: foto != null ? NetworkImage(foto) : null,
                  child: foto == null
                      ? const Icon(Icons.person, size: 56)
                      : null,
                ),
              ),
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
