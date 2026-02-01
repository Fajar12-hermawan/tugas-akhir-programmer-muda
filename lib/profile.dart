import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'about.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Informasi Akun',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            Text('Nama', style: TextStyle(color: Colors.grey[600])),
            Text(
              user?.displayName ?? 'Tidak ada nama',
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 12),

            Text('Email', style: TextStyle(color: Colors.grey[600])),
            Text(user?.email ?? '-', style: const TextStyle(fontSize: 16)),

            const Divider(height: 32),

            ListTile(
              leading: const Icon(Icons.info_outline),
              title: const Text('About Me'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AboutPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
