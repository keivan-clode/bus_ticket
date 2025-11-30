import 'package:flutter/material.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({Key? key}) : super(key: key);

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('اسکن QR کد'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.qr_code_scanner, size: 100, color: Colors.blue[700]),
            const SizedBox(height: 20),
            const Text(
              'صفحه اسکن QR کد',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'در اینجا QR کد دستگاه اسکن می‌شود',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                // شبیه‌سازی اسکن موفق
                Navigator.pushNamed(
                  context,
                  '/payment',
                  arguments: {'deviceId': 'test-device-123'},
                );
              },
              child: const Text('شبیه‌سازی اسکن موفق'),
            ),
          ],
        ),
      ),
    );
  }
}