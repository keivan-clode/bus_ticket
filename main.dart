import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app_state.dart';
import 'screens/scan_screen.dart';
import 'screens/payment_screen.dart';
import 'screens/login_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/wallet_topup_screen.dart';
import 'screens/trip_history_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/register_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/help_support_screen.dart';
import 'screens/transaction_history_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/settings_screen.dart'; // این خط رو اضافه کن

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AppState(),
      child: MaterialApp(
        title: 'سامانه بلیط اتوبوس',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: const SplashScreen(), // این خط رو عوض کن
        debugShowCheckedModeBanner: false,
        routes: {
          '/dashboard': (context) => const DashboardScreen(),
          '/scan': (context) => const ScanScreen(),
          '/payment': (context) {
            final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
            return PaymentScreen(deviceId: args?['deviceId'] ?? '');
          },
          '/login': (context) => const LoginScreen(),
          '/wallet': (context) => const WalletTopupScreen(),
          '/trip-history': (context) => const TripHistoryScreen(),
          '/profile': (context) => const ProfileScreen(),
          '/register': (context) => const RegisterScreen(),
          '/help': (context) => const HelpSupportScreen(), // اضافه کن
          '/transactions': (context) => const TransactionHistoryScreen(), // اضافه کن
          '/edit-profile': (context) => const EditProfileScreen(), // این خط رو اضافه کن
          '/settings': (context) => const SettingsScreen(), // این خط رو اضافه کن
        },
      ),
    );
  }
}