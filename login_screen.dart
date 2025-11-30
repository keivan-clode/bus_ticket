import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../services/auth_service.dart';
import '../app_state.dart';
import '../models/user_model.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // لوگو و عنوان
                const SizedBox(height: 40),
                Icon(
                  Icons.directions_bus,
                  size: 80,
                  color: Colors.blue[700],
                ),
                const SizedBox(height: 20),
                const Text(
                  'سامانه بلیط اتوبوس',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'لطفاً وارد حساب کاربری خود شوید',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
                
                const SizedBox(height: 40),
                
                // فیلد شماره موبایل
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly, // فقط اعداد مجاز
                  ],
                  decoration: InputDecoration(
                    labelText: 'شماره موبایل',
                    prefixIcon: const Icon(Icons.phone),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'لطفاً شماره موبایل را وارد کنید';
                    }
                    
                    // حذف همه کاراکترهای غیرعددی
                    final cleanedPhone = value.replaceAll(RegExp(r'[^0-9]'), '');
                    
                    // بررسی طول
                    if (cleanedPhone.length != 11) {
                      return 'شماره موبایل باید ۱۱ رقم باشد';
                    }
                    
                    // بررسی شروع با 09
                    if (!cleanedPhone.startsWith('09')) {
                      return 'شماره موبایل باید با 09 شروع شود';
                    }
                    
                    return null;
                  },
                ),
                
                const SizedBox(height: 20),
                
                // فیلد رمز عبور
                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'رمز عبور',
                    prefixIcon: const Icon(Icons.lock),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'لطفاً رمز عبور را وارد کنید';
                    }
                    if (value.length < 6) {
                      return 'رمز عبور باید حداقل ۶ کاراکتر باشد';
                    }
                    
                    // بررسی اینکه رمز فقط عدد نباشد
                    if (RegExp(r'^\d+$').hasMatch(value)) {
                      return 'رمز عبور نباید فقط عدد باشد';
                    }
                    
                    return null;
                  },
                ),
                
                const SizedBox(height: 30),
                
                // دکمه ورود
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[700],
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            'ورود',
                            style: TextStyle(fontSize: 18),
                          ),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // لینک ثبت‌نام
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'حساب کاربری ندارید؟',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    const SizedBox(width: 5),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, '/register');
                      },
                      child: Text(
                        'ثبت‌نام',
                        style: TextStyle(
                          color: Colors.blue[700],
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _login() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // استفاده از سرویس واقعی
      final user = await AuthService.login(
        _phoneController.text,
        _passwordController.text,
      );

      setState(() {
        _isLoading = false;
      });

      if (user != null) {
        // ذخیره کاربر در AppState
        final appState = Provider.of<AppState>(context, listen: false);
        appState.login(user);

        // رفتن به داشبورد
        Navigator.pushReplacementNamed(context, '/dashboard');
      } else {
        // نمایش خطا
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('شماره موبایل یا رمز عبور اشتباه است'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}