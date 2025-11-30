import 'package:flutter/material.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('راهنما و پشتیبانی'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // کارت راهنمای استفاده
            _buildInfoCard(
              icon: Icons.qr_code_scanner,
              title: 'نحوه استفاده از برنامه',
              description: '۱. وارد حساب کاربری خود شوید\n'
                          '۲. از منوی اصلی گزینه "اسکن QR" را انتخاب کنید\n'
                          '۳. کد QR دستگاه را اسکن کنید\n'
                          '۴. مبلغ بلیط را پرداخت کنید',
            ),
            
            const SizedBox(height: 16),
            
            // کارت شارژ کیف پول
            _buildInfoCard(
              icon: Icons.account_balance_wallet,
              title: 'نحوه شارژ کیف پول',
              description: '۱. به صفحه داشبورد بروید\n'
                          '۲. گزینه "شارژ کیف پول" را انتخاب کنید\n'
                          '۳. مبلغ مورد نظر را انتخاب کنید\n'
                          '۴. پرداخت را انجام دهید',
            ),
            
            const SizedBox(height: 16),
            
            // کارت پشتیبانی
            _buildInfoCard(
              icon: Icons.support_agent,
              title: 'پشتیبانی',
              description: 'تلفن پشتیبانی: ۰۲۱-۱۲۳۴۵۶۷۸\n'
                          'ایمیل: support@busapp.ir\n'
                          'ساعات کاری: ۸ صبح تا ۱۶ عصر',
            ),
            
            const SizedBox(height: 24),
            
            // سوالات متداول
            const Text(
              'سوالات متداول',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            
            const SizedBox(height: 12),
            
            ExpansionTile(
              title: const Text('اگر موجودی من کم شود چه اتفاقی می‌افتد؟'),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'در صورت کمبود موجودی، می‌توانید از بخش "شارژ کیف پول" اقدام به افزایش موجودی کنید.',
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                ),
              ],
            ),
            
            ExpansionTile(
              title: const Text('آیا می‌توانم بلیط را کنسل کنم؟'),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                    'پس از پرداخت بلیط، امکان کنسلی وجود ندارد.',
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 40, color: Colors.blue[700]),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}