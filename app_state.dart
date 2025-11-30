import 'package:flutter/foundation.dart';
import 'models/user_model.dart';

class AppState with ChangeNotifier {
  User? _currentUser;
  double _walletBalance = 0.0;
  List<Map<String, dynamic>> _trips = []; // لیست سفرها
  List<Map<String, dynamic>> _transactions = []; // لیست تراکنش‌ها

  User? get currentUser => _currentUser;
  double get walletBalance => _walletBalance;
  List<Map<String, dynamic>> get trips => _trips;
  List<Map<String, dynamic>> get transactions => _transactions; // Getter برای تراکنش‌ها

  // محاسبه تعداد بلیط قابل خرید
  int get availableTickets {
    return (_walletBalance / 4500).floor();
  }

  // لاگین کاربر
  void login(User user) {
    _currentUser = user;
    _walletBalance = user.walletBalance;
    notifyListeners();
  }

  // لاگاوت کاربر
  void logout() {
    _currentUser = null;
    _walletBalance = 0.0;
    _trips.clear();
    _transactions.clear(); // پاک کردن تاریخچه تراکنش‌ها
    notifyListeners();
  }

  // شارژ کیف پول
  void topUpWallet(double amount) {
    _walletBalance += amount;
    
    // اضافه کردن تراکنش شارژ
    _transactions.insert(0, {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'type': 'topup',
      'amount': amount,
      'description': 'شارژ کیف پول',
      'date': DateTime.now(),
      'isSuccess': true,
    });
    
    notifyListeners();
  }

  // پرداخت بلیط
  void payForTicket(double amount) {
    _walletBalance -= amount;
    notifyListeners();
  }

  // به‌روزرسانی موجودی
  void updateBalance(double newBalance) {
    _walletBalance = newBalance;
    notifyListeners();
  }

  // به‌روزرسانی پروفایل کاربر
  void updateProfile(String name, String phone) {
    if (_currentUser != null) {
      _currentUser = User(
        id: _currentUser!.id,
        phone: phone,
        name: name,
        walletBalance: _currentUser!.walletBalance,
      );
      notifyListeners();
    }
  }

  // اضافه کردن سفر جدید
  void addTrip(String deviceId, double amount, bool isSuccess) {
    _trips.insert(0, {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'deviceId': deviceId,
      'amount': amount,
      'date': DateTime.now(),
      'isSuccess': isSuccess,
    });
    
    // اضافه کردن تراکنش پرداخت بلیط
    _transactions.insert(0, {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'type': 'payment',
      'amount': -amount, // مقدار منفی برای پرداخت
      'description': 'پرداخت بلیط - $deviceId',
      'date': DateTime.now(),
      'isSuccess': isSuccess,
    });
    
    notifyListeners();
  }
}