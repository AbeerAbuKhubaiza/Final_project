import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_text_styles.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const CircleAvatar(
          radius: 24,
          backgroundImage: AssetImage(
            'assets/images/profile.jpg',
          ), 
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Hello', style: AppTextStyles.body.copyWith(fontSize: 14)),
            Text(
              'Let\'s Shop!',
              style: AppTextStyles.title.copyWith(fontSize: 18),
            ),
          ],
        ),
        const Spacer(),
        _buildIconBtn(Icons.notifications_none),
        const SizedBox(width: 10),
        _buildIconBtn(Icons.nightlight_round_outlined),
      ],
    );
  }

  Widget _buildIconBtn(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.grey.withOpacity(0.3)),
      ),
      child: Icon(icon, color: AppColors.primary),
    );
  }
}
