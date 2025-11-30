import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../services/wallet_service.dart';

class PaymentScreen extends StatefulWidget {
  final String deviceId;

  const PaymentScreen({Key? key, required this.deviceId}) : super(key: key);

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  bool _isPaying = false;
  bool _paymentSuccess = false;
  bool _paymentFailed = false;
  final double _ticketPrice = 4500.0; // قیمت ثابت بلیط

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('پرداخت بلیط'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: Consumer<AppState>(
        builder: (context, appState, child) {
          return Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // آیکون وضعیت پرداخت
                Icon(
                  _paymentSuccess ? Icons.check_circle : 
                  _paymentFailed ? Icons.error : Icons.payment,
                  size: 80,
                  color: _paymentSuccess ? Colors.green : 
                         _paymentFailed ? Colors.red : Colors.blue,
                ),
                
                const SizedBox(height: 20),
                
                // متن وضعیت
                Text(
                  _paymentSuccess ? 'پرداخت موفق!' : 
                  _paymentFailed ? 'پرداخت ناموفق' : 'آماده پرداخت',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: _paymentSuccess ? Colors.green : 
                           _paymentFailed ? Colors.red : Colors.black,
                  ),
                ),
                
                const SizedBox(height: 10),
                
                // اطلاعات دستگاه
                Text(
                  'دستگاه: ${widget.deviceId}',
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
                
                const SizedBox(height: 20),
                
                // مبلغ بلیط
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'مبلغ بلیط:',
                        style: TextStyle(fontSize: 18),
                      ),
                      Text(
                        '۴,۵۰۰ تومان',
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

                // موجودی کاربر
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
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
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: appState.walletBalance >= _ticketPrice 
                              ? Colors.green 
                              : Colors.red,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // تعداد بلیط قابل خرید
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.blue[100]!),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'تعداد بلیط قابل خرید:',
                        style: TextStyle(fontSize: 16),
                      ),
                      Text(
                        '${appState.availableTickets} بلیط',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue[700],
                        ),
                      ),
                    ],
                  ),
                ),

                // اخطار اگر موجودی کم باشد
                if (appState.walletBalance < _ticketPrice && !_paymentSuccess && !_paymentFailed)
                  Container(
                    margin: const EdgeInsets.only(top: 10),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.orange[50],
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.orange),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.warning, color: Colors.orange[700]),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text(
                            'موجودی شما برای پرداخت این بلیط کافی نیست',
                            style: TextStyle(color: Colors.orange),
                          ),
                        ),
                      ],
                    ),
                  ),
                
                const SizedBox(height: 30),
                
                // دکمه پرداخت
                if (!_paymentSuccess && !_paymentFailed)
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: (appState.walletBalance < _ticketPrice || _isPaying) ? null : _processPayment,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue[700],
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: _isPaying
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              'پرداخت',
                              style: TextStyle(fontSize: 18),
                            ),
                    ),
                  ),
                
                // دکمه بازگشت بعد از پرداخت
                if (_paymentSuccess || _paymentFailed)
                  Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamedAndRemoveUntil(
                              context,
                              '/dashboard',
                              (route) => false,
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _paymentSuccess ? Colors.green : Colors.blue[700],
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: const Text(
                            'بازگشت به خانه',
                            style: TextStyle(fontSize: 18),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      if (_paymentFailed)
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: OutlinedButton(
                            onPressed: () {
                              setState(() {
                                _paymentFailed = false;
                                _isPaying = false;
                              });
                            },
                            child: const Text(
                              'تلاش مجدد',
                              style: TextStyle(fontSize: 18),
                            ),
                          ),
                        ),
                    ],
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _processPayment() async {
    setState(() {
      _isPaying = true;
    });

    // استفاده از سرویس پرداخت
    final success = await WalletService.payForTicket(widget.deviceId, _ticketPrice);

    setState(() {
      _isPaying = false;
    });

    if (success) {
      // به‌روزرسانی موجودی در AppState
      final appState = Provider.of<AppState>(context, listen: false);
      appState.payForTicket(_ticketPrice);
      
      // اضافه کردن به تاریخچه سفرها
      appState.addTrip(widget.deviceId, _ticketPrice, true);

      setState(() {
        _paymentSuccess = true;
      });
    } else {
      setState(() {
        _paymentFailed = true;
      });
    }
  }
}