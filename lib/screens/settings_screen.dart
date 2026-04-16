import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<SettingsProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Cài đặt hệ thống")),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text("Giao diện", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode),
            title: const Text("Chế độ tối (Dark Mode)"),
            value: settings.isDarkMode,
            onChanged: (val) => settings.toggleTheme(val),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text("Thông báo & Bảo mật", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.notifications),
            title: const Text("Nhận thông báo tin tức"),
            value: settings.isNotificationEnabled,
            onChanged: (val) => settings.toggleNotifications(val),
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text("Ngôn ngữ"),
            trailing: const Text("Tiếng Việt"),
            onTap: () {},
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info_outline),
            title: const Text("Về ứng dụng"),
            subtitle: const Text("Phiên bản 1.0.1 - News App Hương"),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}