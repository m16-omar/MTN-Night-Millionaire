import 'package:flutter/material.dart';
import '../../../const/app_colors.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text('Settings', style: TextStyle(color: AppColors.textPrimary)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
            title: Text('Push Notifications', style: TextStyle(color: AppColors.textPrimary)),
            trailing: Switch(value: true, onChanged: null, activeThumbColor: AppColors.accentGold),
          ),
          Divider(color: AppColors.cardBorder),
          ListTile(
            title: Text('Sound Effects', style: TextStyle(color: AppColors.textPrimary)),
            trailing: Switch(value: true, onChanged: null, activeThumbColor: AppColors.accentGold),
          ),
          Divider(color: AppColors.cardBorder),
          ListTile(
            title: Text('App Version', style: TextStyle(color: AppColors.textPrimary)),
            subtitle: Text('v1.0.0', style: TextStyle(color: AppColors.textMuted)),
          ),
        ],
      ),
    );
  }
}
