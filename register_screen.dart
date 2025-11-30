import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';
import '../services/auth_service.dart';
import '../models/user_model.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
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
                  'ثبت‌نام در سامانه',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'لطفاً اطلاعات خود را وارد کنید',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey[600],
                  ),
                ),
                
                const SizedBox(height: 40),
                
                // فیلد نام کامل
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'نام و نام خانوادگی',
                    prefixIcon: const Icon(Icons.person),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'لطفاً نام خود را وارد کنید';
                    }

                    // بررسی کاراکترهای مجاز (فقط حروف فارسی، انگلیسی و فاصله)
                    final validNameRegex = RegExp(r'^[\u0600-\u06FF\sA-Za-z]+$');

                    if (!validNameRegex.hasMatch(value)) {
                      return 'نام باید فقط شامل حروف فارسی، انگلیسی و فاصله باشد';
                    }

                    if (value.length < 2) {
                      return 'نام باید حداقل ۲ کاراکتر باشد';
                    }

                    return null;
                  },
                ),
                
                const SizedBox(height: 20),
                
                // فیلد شماره موبایل
                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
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

                    // حذف فاصله و کاراکترهای غیرعددی
                    final cleanedPhone = value.replaceAll(RegExp(r'[^\d]'), '');

                    if (cleanedPhone.length != 11) {
                      return 'شماره موبایل باید ۱۱ رقم باشد';
                    }

                    if (!cleanedPhone.startsWith('09')) {
                      return 'شماره موبایل باید با 09 شروع شود';
                    }

                    if (cleanedPhone != value) {
                      return 'فقط اعداد مجاز هستند (بدون فاصله یا کاراکترهای دیگر)';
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
                
                const SizedBox(height: 20),
                
                // فیلد تکرار رمز عبور
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'تکرار رمز عبور',
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'لطفاً رمز عبور را تکرار کنید';
                    }
                    if (value != _passwordController.text) {
                      return 'رمز عبور با تکرار آن مطابقت ندارد';
                    }
                    return null;
                  },
                ),
                
                const SizedBox(height: 30),
                
                // دکمه ثبت‌نام
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _register,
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
                            'ثبت‌نام',
                            style: TextStyle(fontSize: 18),
                          ),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // لینک ورود
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'حساب کاربری دارید؟',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    const SizedBox(width: 5),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacementNamed(context, '/login');
                      },
                      child: Text(
                        'ورود',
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

  void _register() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      // استفاده از سرویس ثبت‌نام
      final success = await AuthService.register(
        _phoneController.text,
        _passwordController.text,
        _nameController.text,
      );

      setState(() {
        _isLoading = false;
      });

      if (success) {
        // بعد از ثبت‌نام موفق، کاربر رو لاگین کن
        final user = User(
          id: '2', // ID جدید برای کاربر ثبت‌نام شده
          phone: _phoneController.text,
          name: _nameController.text,
          walletBalance: 0.0, // موجودی اولیه
        );

        final appState = Provider.of<AppState>(context, listen: false);
        appState.login(user);

        // رفتن به داشبورد
        Navigator.pushReplacementNamed(context, '/dashboard');
        
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('ثبت‌نام با موفقیت انجام شد'),
            backgroundColor: Colors.green,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('ثبت‌نام ناموفق بود. لطفاً مجدداً تلاش کنید'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}