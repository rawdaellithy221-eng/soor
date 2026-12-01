import 'package:flutter/material.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';

class CustomerReviewCard extends StatelessWidget {
  final String customerName;
  final double rating;
  final String reviewText;
  const CustomerReviewCard({
    super.key,
    required this.customerName,
    required this.rating,
    required this.reviewText,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.inputBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                customerName,
                style: AppTextStyles.textMedium.copyWith(
                  color: AppColors.text,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              _buildStars(rating),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            reviewText,
            style: AppTextStyles.textMedium.copyWith(
              color: AppColors.inputText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStars(double rating) {
    final fullStars = rating.floor();
    final hasHalf = (rating - fullStars) >= 0.5;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        if (index < fullStars) {
          return const Icon(Icons.star, size: 16, color: Colors.amber);
        }
        if (index == fullStars && hasHalf) {
          return const Icon(Icons.star_half, size: 16, color: Colors.amber);
        }
        return const Icon(Icons.star_border, size: 16, color: Colors.amber);
      }),
    );
  }
}
