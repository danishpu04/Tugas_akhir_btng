import 'package:flutter/material.dart';

class NotifPage extends StatelessWidget {
  const NotifPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> notifications = [
      {
        'title': 'Promo Spesial Hari Ini!',
        'subtitle': 'Diskon 30% untuk semua menu nasi goreng 🍚',
        'time': '2 hours ago',
      },
      {
        'title': 'Pesanan Kamu Sudah Dikirim 🚚',
        'subtitle': 'Cek status pengiriman di halaman pesanan.',
        'time': '5 hours ago',
      },
      {
        'title': 'Resep Baru Telah Tersedia 👩‍🍳',
        'subtitle': 'Coba resep Bakso Pedas dengan level pedas baru!',
        'time': 'Yesterday',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xfffdfdfd),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Notifications",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: notifications.length,
        itemBuilder: (context, index) {
          final notif = notifications[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            elevation: 1,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.orange.shade100,
                child: const Icon(Icons.notifications_active,
                    color: Colors.orange),
              ),
              title: Text(
                notif['title']!,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 15,
                ),
              ),
              subtitle: Text(
                notif['subtitle']!,
                style: const TextStyle(fontSize: 13),
              ),
              trailing: Text(
                notif['time']!,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 11,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
