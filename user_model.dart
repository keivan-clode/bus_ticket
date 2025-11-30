class User {
  final String id;
  final String phone;
  final String name;
  final double walletBalance;

  User({
    required this.id,
    required this.phone,
    required this.name,
    required this.walletBalance,
  });

  // تبدیل از JSON به آبجکت
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      phone: json['phone'] ?? '',
      name: json['name'] ?? '',
      walletBalance: (json['walletBalance'] ?? 0).toDouble(),
    );
  }

  // تبدیل به JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'phone': phone,
      'name': name,
      'walletBalance': walletBalance,
    };
  }

  // متد copyWith برای به‌روزرسانی
  User copyWith({
    String? id,
    String? phone,
    String? name,
    double? walletBalance,
  }) {
    return User(
      id: id ?? this.id,
      phone: phone ?? this.phone,
      name: name ?? this.name,
      walletBalance: walletBalance ?? this.walletBalance,
    );
  }
}