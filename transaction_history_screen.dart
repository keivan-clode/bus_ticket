import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تاریخچه تراکنش‌ها'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: Consumer<AppState>(
        builder: (context, appState, child) {
          final transactions = appState.transactions;

          if (transactions.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.receipt_long, size: 80, color: Colors.grey),
                  SizedBox(height: 20),
                  Text(
                    'هیچ تراکنشی ثبت نشده است',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'پس از اولین تراکنش، تاریخچه شما اینجا نمایش داده می‌شود',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: transactions.length,
            itemBuilder: (context, index) {
              final transaction = transactions[index];
              return _buildTransactionCard(transaction);
            },
          );
        },
      ),
    );
  }

  String _formatNumber(int number) {
    // تبدیل اعداد به فارسی و اضافه کردن جداکننده هزارگان
    String toPersianNumber(String numStr) {
      const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
      const persian = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'];
      
      for (int i = 0; i < english.length; i++) {
        numStr = numStr.replaceAll(english[i], persian[i]);
      }
      return numStr;
    }
    
    // اضافه کردن جداکننده هزارگان
    String addCommas(String number) {
      String result = '';
      int counter = 0;
      for (int i = number.length - 1; i >= 0; i--) {
        counter++;
        result = number[i] + result;
        if (counter % 3 == 0 && i != 0) {
          result = ',$result';
        }
      }
      return result;
    }
    
    return toPersianNumber(addCommas(number.toString()));
  }

  Widget _buildTransactionCard(Map<String, dynamic> transaction) {
    // تبدیل تاریخ از dynamic به DateTime
    DateTime transactionDate;
    if (transaction['date'] is DateTime) {
      transactionDate = transaction['date'] as DateTime;
    } else {
      transactionDate = DateTime.parse(transaction['date'].toString());
    }

    final isTopup = transaction['type'] == 'topup';
    final isSuccess = transaction['isSuccess'] == true;
    final amount = transaction['amount'] as num;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            // آیکون نوع تراکنش
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isTopup 
                  ? Colors.green[50] 
                  : (isSuccess ? Colors.blue[50] : Colors.red[50]),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isTopup ? Icons.add : Icons.remove,
                color: isTopup 
                  ? Colors.green 
                  : (isSuccess ? Colors.blue : Colors.red),
                size: 24,
              ),
            ),
            
            const SizedBox(width: 16),
            
            // اطلاعات تراکنش
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    transaction['description'].toString(),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _formatPersianDate(transactionDate),
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    _formatPersianTime(transactionDate),
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
            
            // مبلغ و وضعیت
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  isTopup 
                    ? '+${_formatNumber(amount.toInt())} تومان'
                    : '-${_formatNumber(amount.abs().toInt())} تومان',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: isTopup 
                      ? Colors.green 
                      : (isSuccess ? Colors.blue : Colors.red),
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: isSuccess ? Colors.green[50] : Colors.red[50],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    isTopup ? 'شارژ' : (isSuccess ? 'موفق' : 'ناموفق'),
                    style: TextStyle(
                      fontSize: 12,
                      color: isSuccess ? Colors.green : Colors.red,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _formatPersianDate(DateTime date) {
    // تبدیل اعداد به فارسی
    String toPersianNumber(String number) {
      const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
      const persian = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'];
      
      for (int i = 0; i < english.length; i++) {
        number = number.replaceAll(english[i], persian[i]);
      }
      return number;
    }
    
    // تبدیل میلادی به شمسی (محاسبه ساده)
    int gregorianYear = date.year;
    int gregorianMonth = date.month;
    int gregorianDay = date.day;
    
    int persianYear, persianMonth, persianDay;
    
    // الگوریتم تبدیل ساده
    if (gregorianMonth > 2) {
      persianYear = gregorianYear - 621;
    } else {
      persianYear = gregorianYear - 622;
    }
    
    // محاسبه ماه و روز شمسی (ساده شده)
    List<int> daysInPersianMonth = [31, 31, 31, 31, 31, 31, 30, 30, 30, 30, 30, 29];
    int dayOfYear = date.difference(DateTime(gregorianYear, 1, 1)).inDays;
    
    persianMonth = 1;
    persianDay = dayOfYear + 1;
    
    for (int i = 0; i < 12; i++) {
      if (persianDay <= daysInPersianMonth[i]) {
        persianMonth = i + 1;
        break;
      }
      persianDay -= daysInPersianMonth[i];
    }
    
    final year = toPersianNumber(persianYear.toString());
    final month = toPersianNumber(persianMonth.toString().padLeft(2, '0'));
    final day = toPersianNumber(persianDay.toString().padLeft(2, '0'));
    
    final persianMonths = ['فروردین', 'اردیبهشت', 'خرداد', 'تیر', 'مرداد', 'شهریور', 'مهر', 'آبان', 'آذر', 'دی', 'بهمن', 'اسفند'];
    
    return '$year/$month/$day - ${persianMonths[persianMonth - 1]}';
  }

  String _formatPersianTime(DateTime date) {
    // تبدیل اعداد به فارسی
    String toPersianNumber(String number) {
      const english = ['0', '1', '2', '3', '4', '5', '6', '7', '8', '9'];
      const persian = ['۰', '۱', '۲', '۳', '۴', '۵', '۶', '۷', '۸', '۹'];
      
      for (int i = 0; i < english.length; i++) {
        number = number.replaceAll(english[i], persian[i]);
      }
      return number;
    }
    
    final hour = toPersianNumber(date.hour.toString().padLeft(2, '0'));
    final minute = toPersianNumber(date.minute.toString().padLeft(2, '0'));
    
    return 'ساعت $hour:$minute';
  }
}