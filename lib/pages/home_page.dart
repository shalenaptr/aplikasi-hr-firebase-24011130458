
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../services/auth_service.dart';
import 'profil_page.dart';
import 'dokumen_page.dart';
import 'fcm_page.dart';
import 'karyawan/direktori_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _buka(BuildContext context, Widget halaman) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => halaman),
    );
  }

  @override
  Widget build(BuildContext context) {
    final menu = <(IconData, String, String, Widget)>[
      (
        Icons.people_alt_outlined,
        'Direktori Karyawan',
        'Kelola data, pencarian, dan arsip karyawan',
        const DirektoriPage(),
      ),
      (
        Icons.person_outline,
        'Profil Saya',
        'Lihat dan ubah profil akun',
        const ProfilPage(),
      ),
      (
        Icons.folder_open,
        'Dokumen Saya',
        'Upload dan kelola dokumen',
        const DokumenPage(),
      ),
      (
        Icons.notifications_active_outlined,
        'Notifikasi FCM',
        'Lihat token dan uji push notification',
        const FcmPage(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Aplikasi HR'),
        actions: [
          IconButton(
            tooltip: 'Keluar',
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await AuthService().keluar();
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          StreamBuilder<User?>(
            stream: FirebaseAuth.instance.userChanges(),
            builder: (context, snapshot) {
              final user = snapshot.data;
              final fotoUrl = user?.photoURL;

              return Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.all(16),
                  leading: CircleAvatar(
                    radius: 28,
                    backgroundImage:
                        fotoUrl != null ? NetworkImage(fotoUrl) : null,
                    child: fotoUrl == null
                        ? const Icon(Icons.person, size: 30)
                        : null,
                  ),
                  title: Text(
                    'Halo, ${user?.displayName ?? '-'}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(user?.email ?? ''),
                ),
              );
            },
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(8, 20, 8, 8),
            child: Text(
              'Menu Utama',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          for (final (ikon, judul, deskripsi, halaman) in menu)
            Card(
              child: ListTile(
                leading: CircleAvatar(
                  child: Icon(ikon),
                ),
                title: Text(judul),
                subtitle: Text(deskripsi),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => _buka(context, halaman),
              ),
            ),
        ],
      ),
    );
  }
}
