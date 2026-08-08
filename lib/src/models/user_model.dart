class UserModel {
  final String id;
  final String phoneNumber;
  final String fullName;
  final String avatarUrl;
  final double walletBalance;

  UserModel({
    required this.id,
    required this.phoneNumber,
    required this.fullName,
    required this.avatarUrl,
    required this.walletBalance,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      phoneNumber: json['phone_number'] ?? '',
      fullName: json['full_name'] ?? '',
      avatarUrl: json['avatar_url'] ?? '',
      walletBalance: (json['wallet_balance'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'phone_number': phoneNumber,
      'full_name': fullName,
      'avatar_url': avatarUrl,
      'wallet_balance': walletBalance,
    };
  }
}
