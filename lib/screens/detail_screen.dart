import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  final String title;
  final bool isDone;

  const DetailScreen({
    super.key,
    required this.title,
    required this.isDone,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail To-Do")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(title, style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 12),
            Text(
              isDone ? "Status: Selesai ✅" : "Status: Belum Selesai ❌",
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
