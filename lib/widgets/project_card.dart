import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/screens/experience_form.dart';
import 'package:myportofolio_mobile/screens/experience_list_screen.dart';
import 'package:myportofolio_mobile/screens/menu.dart';
import 'package:myportofolio_mobile/screens/project_form.dart';
import 'package:myportofolio_mobile/services/auth_state.dart';
import 'package:provider/provider.dart';

class ItemCard extends StatelessWidget {
  final ItemHomepage item;

  const ItemCard(this.item, {super.key});

  Future<void> _handleTap(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    // Menampilkan SnackBar dengan pesan interaktif.
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text("Kamu telah menekan tombol ${item.name}!")),
      );

    // Navigate ke halaman yang sesuai
    switch (item.name) {
      case "Lihat Pengalaman":
        // Public read: no login required.
        navigator.push(
          MaterialPageRoute(builder: (_) => const ExperienceListScreen()),
        );
      case "Tambah Pengalaman":
        // Opening the form requires login; returns true if an entry was created.
        final created = await ExperienceFormPage.open(context);
        if (created && navigator.mounted) {
          navigator.push(
            MaterialPageRoute(builder: (_) => const ExperienceListScreen()),
          );
        }
      case "Tambah Proyek":
        navigator.push(
          MaterialPageRoute(builder: (_) => const ProjectFormPage()),
        );
      case "Logout":
        final auth = context.read<AuthState>();
        if (!auth.isLoggedIn) {
          messenger.showSnackBar(
            const SnackBar(content: Text('You are not logged in.')),
          );
          return;
        }
        try {
          await auth.logout();
        } catch (_) {
          // Local session is cleared by AuthState regardless.
        }
        messenger.showSnackBar(
          const SnackBar(content: Text('You have been logged out.')),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      // Menggunakan warna sekunder dari skema tema aplikasi.
      color: Theme.of(context).colorScheme.secondary,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        // Aksi ketika kartu ditekan oleh pengguna.
        onTap: () => _handleTap(context),
        child: Container(
          padding: const EdgeInsets.all(8),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, color: Colors.white, size: 30.0),
                const Padding(padding: EdgeInsets.all(3)),
                Text(
                  item.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
