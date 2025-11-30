class WalletService {
  // شبیه‌سازی شارژ کیف پول
  static Future<bool> topUpWallet(double amount) async {
    await Future.delayed(const Duration(seconds: 2));
    
    // در حالت واقعی، اینجا درخواست به API زده می‌شود
    return true; // پرداخت موفق
  }

  // شبیه‌سازی پرداخت بلیط
  static Future<bool> payForTicket(String deviceId, double amount) async {
    await Future.delayed(const Duration(seconds: 1));
    
    // در حالت واقعی، اینجا درخواست به API زده می‌شود
    return true; // پرداخت موفق
  }

  // دریافت تاریخچه تراکنش‌ها
  static Future<List<Map<String, dynamic>>> getTransactionHistory() async {
    await Future.delayed(const Duration(seconds: 1));
    
    // داده‌های تستی
    return [
      {
        'id': '1',
        'type': 'payment',
        'amount': -10000.0,
        'description': 'پرداخت بلیط اتوبوس',
        'date': DateTime.now().subtract(const Duration(hours: 2)),
      },
      {
        'id': '2',
        'type': 'topup',
        'amount': 50000.0,
        'description': 'شارژ کیف پول',
        'date': DateTime.now().subtract(const Duration(days: 1)),
      },
    ];
  }
}