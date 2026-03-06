import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class StaticInfoScreen extends StatelessWidget {
  final String title;
  final String content; 

  const StaticInfoScreen({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: Text(title, style: const TextStyle(color: Colors.white)),
        leading: const BackButton(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(
              title.contains("Privacy")
                  ? Icons.security
                  : title.contains("Help")
                  ? Icons.help
                  : title.contains("Terms")
                  ? Icons.description
                  : Icons.info,
              size: 80,
              color: AppColors.primary,
            ),
            const SizedBox(height: 30),

            const Text(
              "We respect your privacy and protect your data.",
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 20),

            _buildExpansionTile(
              "Introduction",
              "Dummy text for introduction...",
            ),
            _buildExpansionTile("The Information We Collect", "Dummy text..."),
            _buildExpansionTile("How We Use Your Information", "Dummy text..."),
          ],
        ),
      ),
    );
  }

  Widget _buildExpansionTile(String title, String body) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: ExpansionTile(
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        children: [
          Padding(padding: const EdgeInsets.all(15), child: Text(body)),
        ],
      ),
    );
  }
}
