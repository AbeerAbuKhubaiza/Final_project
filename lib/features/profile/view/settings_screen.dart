import 'package:ecommerce_app/routes/app_router.dart';
import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool isNotifEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text("Settings", style: TextStyle(color: Colors.white)),
        leading: const BackButton(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Account Setting",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            _buildSettingItem("Language", "English", Icons.language, () {}),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade200),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.notifications_none,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 15),
                  const Text(
                    "Notification",
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const Spacer(),
                  Switch(
                    value: isNotifEnabled,
                    activeColor: AppColors.primary,
                    onChanged: (v) => setState(() => isNotifEnabled = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            _buildSettingItem(
              "Privacy",
              "",
              Icons.security,
              () => _openStaticPage(context, "Privacy"),
            ),

            const SizedBox(height: 30),
            const Text(
              "Support & Other",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            _buildSettingItem(
              "Helps Center",
              "",
              Icons.help_outline,
              () => _openStaticPage(context, "Helps Center"),
            ),
            const SizedBox(height: 10),
            _buildSettingItem(
              "Terms & Condition",
              "",
              Icons.description,
              () => _openStaticPage(context, "Terms & Condition"),
            ),
            const SizedBox(height: 10),
            _buildSettingItem(
              "About Us",
              "",
              Icons.info_outline,
              () => _openStaticPage(context, "About Us"),
            ),
          ],
        ),
      ),
    );
  }

  void _openStaticPage(BuildContext context, String title) {
    Navigator.pushNamed(
      context,
      AppRouter.staticPage,
      arguments: {'title': title, 'content': 'Dummy content...'},
    );
  }

  Widget _buildSettingItem(
    String title,
    String subtitle,
    IconData icon,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade200),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(width: 15),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                if (subtitle.isNotEmpty)
                  Text(
                    subtitle,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
