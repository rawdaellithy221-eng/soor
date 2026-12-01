import 'package:flutter/material.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/localization/localization_context.dart';
import 'package:soor/core/widgets/button_custom.dart';

class BookingRatingSheet extends StatefulWidget {
  const BookingRatingSheet({
    super.key,
    required this.initialRatings,
    required this.onSubmit,
  });

  final List<int> initialRatings;
  final ValueChanged<List<int>> onSubmit;

  @override
  State<BookingRatingSheet> createState() => _BookingRatingSheetState();
}

class _BookingRatingSheetState extends State<BookingRatingSheet> {
  static const _categories = [
    'reviewAppearance',
    'reviewPunctuality',
    'reviewManners',
    'reviewTrust',
    'reviewSatisfaction',
  ];

  late final List<int> _ratings = List.generate(
    _categories.length,
    (index) =>
        index < widget.initialRatings.length ? widget.initialRatings[index] : 3,
  );
  bool _submitted = false;

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: Directionality.of(context),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _header(context),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: _submitted ? _successView() : _ratingForm(),
        ),
      ],
    ),
  );

  Widget _header(BuildContext context) => Container(
    height: 76,
    color: const Color(0xFF2B2B2B),
    child: Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          top: 9,
          child: Container(
            width: 38,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white38,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ),
        Positioned(
          right: 18,
          bottom: 12,
          child: Text(
            context.l10n.ratingTitle,
            style: AppTextStyles.textMedium.copyWith(
              color: AppColors.text,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Positioned(
          left: 8,
          bottom: 5,
          child: IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close, color: AppColors.text, size: 23),
          ),
        ),
      ],
    ),
  );

  Widget _ratingForm() => Container(
    key: const ValueKey('rating-form'),
    width: double.infinity,
    color: const Color(0xFF0A0A0A),
    padding: const EdgeInsets.fromLTRB(16, 15, 16, 18),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ...List.generate(_categories.length, (index) => _ratingCard(index)),
        const SizedBox(height: 8),
        ButtonCustom(
          title: context.l10n.send,
          onPressed: () {
            widget.onSubmit(List<int>.unmodifiable(_ratings));
            setState(() => _submitted = true);
          },
        ),
      ],
    ),
  );

  Widget _ratingCard(int index) => Container(
    height: 58,
    margin: const EdgeInsets.only(bottom: 7),
    padding: const EdgeInsets.symmetric(horizontal: 11),
    decoration: BoxDecoration(
      color: const Color(0xFF262626),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Row(
      children: [

        Expanded(
          child: Text(
            _categoryLabel(context, index),
            style: AppTextStyles.textMedium.copyWith(
              color: AppColors.text,
              fontSize: 13,
            ),
          ),
        ),
        for (var star = 1; star <= 5; star++)
          InkWell(
            onTap: () => setState(() => _ratings[index] = star),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 1),
              child: Icon(
                star <= _ratings[index] ? Icons.star : Icons.star_border,
                size: 23,
                color: star <= _ratings[index]
                    ? const Color(0xFFF5A623)
                    : const Color(0xFF858585),
              ),
            ),
          ),
      ],
    ),
  );

  String _categoryLabel(BuildContext context, int index) =>
      switch (_categories[index]) {
        'reviewAppearance' => context.l10n.reviewAppearance,
        'reviewPunctuality' => context.l10n.reviewPunctuality,
        'reviewManners' => context.l10n.reviewManners,
        'reviewTrust' => context.l10n.reviewTrust,
        _ => context.l10n.reviewSatisfaction,
      };

  Widget _successView() => Container(
    key: const ValueKey('rating-success'),
    width: double.infinity,
    color: const Color(0xFF0A0A0A),
    padding: const EdgeInsets.fromLTRB(20, 35, 20, 22),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 120,
          height: 120,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 92,
                height: 92,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFF5A623),
                ),
                alignment: Alignment.center,
                child: const Text(
                  '☺',
                  style: TextStyle(
                    color: Color(0xFF3B2500),
                    fontSize: 57,
                    height: 1,
                  ),
                ),
              ),
              const Positioned(
                top: 6,
                right: 11,
                child: Icon(
                  Icons.auto_awesome,
                  color: Color(0xFFFFD779),
                  size: 20,
                ),
              ),
              const Positioned(
                bottom: 12,
                left: 5,
                child: Icon(
                  Icons.auto_awesome,
                  color: Color(0xFFFFD779),
                  size: 15,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Text(
          context.l10n.ratingSuccess,
          textAlign: TextAlign.center,
          style: AppTextStyles.textRegular.copyWith(
            color: AppColors.text,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 32),
        ButtonCustom(
          title: context.l10n.close,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ],
    ),
  );
}
