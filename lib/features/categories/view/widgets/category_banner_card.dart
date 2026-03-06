import 'package:flutter/material.dart';

class CategoryBannerCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String? imageUrl;
  final Color color;

  const CategoryBannerCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.imageUrl,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
      ), 
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              ],
            ),
          ),
          if (imageUrl != null)
            Expanded(
              flex: 2, 
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 8.0,
                ), 
                child: Image.network(
                  imageUrl!,
                  fit: BoxFit.contain, 
                  alignment: Alignment.centerRight, 
                ),
              ),
            ),
        ],
      ),
    );
  }
}
