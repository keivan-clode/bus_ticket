import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('پروفایل کاربر'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: Consumer<AppState>(
        builder: (context, appState, child) {
          final user = appState.currentUser;
          
          if (user == null) {
            return const Center(
              child: Text('کاربر لاگین نکرده است'),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // کارت اطلاعات کاربر
                Card(
                  elevation: 4,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        // آواتار کاربر
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.blue[100],
                          ),
                          child: Icon(
                            Icons.person,
                            size: 40,
                            color: Colors.blue[700],
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        // اطلاعات کاربر
                        _buildInfoRow('نام:', user.name),
                        _buildInfoRow('شماره موبایل:', user.phone),
                        _buildInfoRow('موجودی:', '${(appState.walletBalance / 1000).toStringAsFixed(1)} هزار تومان'),
                        _buildInfoRow('بلیط قابل استفاده:', '${appState.availableTickets} بلیط'),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // منوی تنظیمات
                Card(
                  elevation: 2,
                  child: Column(
                    children: [
                      _buildMenuButton(
                        icon: Icons.edit,
                        title: 'ویرایش پروفایل',
                        onTap: () {
                          Navigator.pushNamed(context, '/edit-profile');
                        },
                      ),
                      _buildDivider(),
                      _buildMenuButton(
                        icon: Icons.account_balance_wallet,
                        title: 'تاریخچه تراکنش‌ها',
                        onTap: () {
                          Navigator.pushNamed(context, '/transactions');
                        },
                      ),
                      _buildDivider(),
                      _buildMenuButton(
                        icon: Icons.help,
                        title: 'راهنما و پشتیبانی',
                        onTap: () {
                          Navigator.pushNamed(context, '/help');
                        },
                      ),
                      _buildDivider(),
                      _buildMenuButton(
                        icon: Icons.settings,
                        title: 'تنظیمات',
                        onTap: () {
                          Navigator.pushNamed(context, '/settings');
                        },
                      ),
                      _buildDivider(),
                      _buildMenuButton(
                        icon: Icons.info,
                        title: 'درباره برنامه',
                        onTap: () {
                          _showAboutDialog(context);
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // دکمه خروج
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      _showLogoutDialog(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text(
                      'خروج از حساب کاربری',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuButton({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue[700]),
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }

  Widget _buildDivider() {
    return Divider(height: 1, color: Colors.grey[300]);
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('درباره برنامه'),
        content: const Text(
          'سامانه بلیط اتوبوس\n\n'
          'نسخه: ۱.۰.۰\n'
          'توسعه‌دهنده: تیم دانشگاهی\n\n'
          'این برنامه برای پرداخت الکترونیکی بلیط اتوبوس طراحی شده است.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('باشه'),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('خروج از حساب'),
        content: const Text('آیا مطمئن هستید که می‌خواهید از حساب کاربری خود خارج شوید؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('انصراف'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // بستن دیالوگ
              _performLogout(context);
            },
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('خروج'),
          ),
        ],
      ),
    );
  }

  void _performLogout(BuildContext context) {
    final appState = Provider.of<AppState>(context, listen: false);
    appState.logout();
    
    // رفتن به صفحه لاگین
    Navigator.pushNamedAndRemoveUntil(
      context, 
      '/login', 
      (route) => false
    );
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('با موفقیت از حساب کاربری خارج شدید'),
        backgroundColor: Colors.green,
      ),
    );
  }
}