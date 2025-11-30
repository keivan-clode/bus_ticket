import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../services/wallet_service.dart';

class WalletTopupScreen extends StatefulWidget {
  const WalletTopupScreen({Key? key}) : super(key: key);

  @override
  State<WalletTopupScreen> createState() => _WalletTopupScreenState();
}

class _WalletTopupScreenState extends State<WalletTopupScreen> {
  final List<int> _amounts = [10000, 20000, 50000, 100000, 200000];
  int? _selectedAmount;
  bool _isProcessing = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('شارژ کیف پول'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: Consumer<AppState>(
        builder: (context, appState, child) {
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // موجودی فعلی
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'موجودی فعلی:',
                        style: TextStyle(fontSize: 16),
                      ),
                      Text(
                        '${(appState.walletBalance / 1000).toStringAsFixed(1)} هزار تومان',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[700],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // تعداد بلیط قابل خرید
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.blue[100]!),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'بلیط قابل خرید:',
                        style: TextStyle(fontSize: 14),
                      ),
                      Text(
                        '${appState.availableTickets} بلیط',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[700],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // عنوان انتخاب مبلغ
                const Text(
                  'مبلغ مورد نظر را انتخاب کنید:',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                // دکمه‌های مبلغ‌های پیشنهادی
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: _amounts.map((amount) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedAmount = amount;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 12,
                        ),
                        decoration: BoxDecoration(
                          color: _selectedAmount == amount
                              ? Colors.blue[700]
                              : Colors.white,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: _selectedAmount == amount
                                ? Colors.blue[700]!
                                : Colors.grey[300]!,
                          ),
                        ),
                        child: Text(
                          '${amount ~/ 1000} هزار تومان',
                          style: TextStyle(
                            color: _selectedAmount == amount
                                ? Colors.white
                                : Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),

                const SizedBox(height: 20),

                // مبلغ دلخواه
                const Text(
                  'یا مبلغ دلخواه وارد کنید:',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    hintText: 'مبلغ به تومان',
                    prefixIcon: const Icon(Icons.attach_money),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  onChanged: (value) {
                    if (value.isNotEmpty) {
                      setState(() {
                        _selectedAmount = int.tryParse(value);
                      });
                    }
                  },
                ),

                const Spacer(),

                // دکمه پرداخت
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _selectedAmount == null || _isProcessing
                        ? null
                        : _processPayment,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[700],
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: _isProcessing
                        ? const CircularProgressIndicator(color: Colors.white)
                        : Text(
                            'پرداخت ${_selectedAmount != null ? '${_selectedAmount! ~/ 1000} هزار تومان' : ''}',
                            style: const TextStyle(fontSize: 18),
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

  void _processPayment() async {
    if (_selectedAmount == null) return;

    setState(() {
      _isProcessing = true;
    });

    // استفاده از سرویس واقعی
    final success = await WalletService.topUpWallet(_selectedAmount!.toDouble());

    setState(() {
      _isProcessing = false;
    });

    if (success && mounted) {
      // به‌روزرسانی موجودی در AppState
      final appState = Provider.of<AppState>(context, listen: false);
      appState.topUpWallet(_selectedAmount!.toDouble());

      // نمایش پیام موفقیت
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('شارژ کیف پول به مبلغ ${_selectedAmount} تومان با موفقیت انجام شد'),
          backgroundColor: Colors.green,
        ),
      );

      // بازگشت به صفحه قبلی
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          Navigator.pop(context);
        }
      });
    } else if (mounted) {
      // نمایش خطا
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('پرداخت ناموفق بود. لطفاً مجدداً تلاش کنید'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}