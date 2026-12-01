import 'package:flutter/material.dart';
import 'package:soor/core/theme/colors/app_colors.dart';
import 'package:soor/core/theme/styles/app_text_style.dart';
import 'package:soor/core/localization/localization_context.dart';

class DetailsPanel extends StatelessWidget {
  const DetailsPanel({super.key, required this.title, required this.children});
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    margin: const EdgeInsets.only(bottom: 9),
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      color: AppColors.background,
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: AppColors.border),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTextStyles.textMedium.copyWith(
            color: AppColors.inputText,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 7),
        ...children,
      ],
    ),
  );
}

class BookingDateField extends StatelessWidget {
  const BookingDateField({
    super.key,
    required this.value,
    required this.onSelected,
  });
  final DateTime? value;
  final ValueChanged<DateTime> onSelected;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _Label(context.l10n.bookingStartTime),
      const SizedBox(height: 5),
      InkWell(
        onTap: () async {
          final date = await showDatePicker(
            context: context,
            initialDate: value ?? DateTime.now(),
            firstDate: DateTime.now(),
            lastDate: DateTime.now().add(const Duration(days: 365)),
          );
          if (date == null || !context.mounted) return;
          final time = await showTimePicker(
            context: context,
            initialTime: TimeOfDay.fromDateTime(value ?? DateTime.now()),
          );
          if (time != null) {
            onSelected(
              DateTime(date.year, date.month, date.day, time.hour, time.minute),
            );
          }
        },
        child: Container(
          height: 34,
          padding: const EdgeInsets.symmetric(horizontal: 9),
          decoration: BoxDecoration(
            color: AppColors.inputBackground,
            border: Border.all(color: AppColors.border),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: .start,
            children: [
              Text(
                value == null
                    ? context.l10n.bookingDateHint
                    : '${value!.year}/${value!.month.toString().padLeft(2, '0')}/${value!.day.toString().padLeft(2, '0')}  ${value!.hour.toString().padLeft(2, '0')}:${value!.minute.toString().padLeft(2, '0')}',
                style: AppTextStyles.textMedium.copyWith(
                  color: value == null ? AppColors.inputText : AppColors.text,
                  fontSize: 11,
                ),
              ),
              Spacer(),
              const Icon(
                Icons.calendar_month_outlined,
                color: AppColors.textLight,
                size: 16,
              ),
            ],
          ),
        ),
      ),
    ],
  );
}

class QuantityCounter extends StatelessWidget {
  const QuantityCounter({
    super.key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.subtitle,
  });
  final String title;
  final int value;
  final ValueChanged<int> onChanged;
  final String? subtitle;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            title,
            style: AppTextStyles.textMedium.copyWith(
              color: AppColors.text,
              fontSize: 15,
            ),
          ),
          if (subtitle != null)
            Text(
              '  $subtitle',
              style: AppTextStyles.textMedium.copyWith(
                color: AppColors.inputText,
                fontSize: 15,
              ),
            ),
        ],
      ),
      const SizedBox(height: 5),
      Container(
        height: 31,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(9),
        ),
        child: Row(
          children: [
            IconButton(
              onPressed: () => onChanged(value + 1),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 36),
              icon: const Icon(Icons.add, color: AppColors.text, size: 15),
            ),
            Expanded(
              child: Center(
                child: Text(
                  '$value',
                  style: AppTextStyles.textMedium.copyWith(
                    color: AppColors.text,
                    fontSize: 11,
                  ),
                ),
              ),
            ),
            IconButton(
              onPressed: () => onChanged(value - 1),
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(minWidth: 36),
              icon: const Icon(Icons.remove, color: AppColors.text, size: 15),
            ),
          ],
        ),
      ),
    ],
  );
}

class OptionSelector extends StatelessWidget {
  const OptionSelector({
    super.key,
    required this.label,
    required this.options,
    required this.selected,
    required this.onSelected,
  });
  final String label;
  final List<String> options;
  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _Label(label),
      const SizedBox(height: 5),
      Row(
        mainAxisAlignment: .start,
        children: options.map((option) {
          final active = option == selected;
          return Expanded(
            child: Padding(
              padding: const EdgeInsetsDirectional.only(start: 4),
              child: InkWell(
                onTap: () => onSelected(option),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  height: 27,
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    border: Border.all(
                      color: active
                          ? AppColors.secondaryGold
                          : AppColors.border,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (active) const SizedBox(width: 4),
                      Flexible(
                        child: Text(
                          option,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.textMedium.copyWith(
                            color: AppColors.text,
                            fontSize: 10,
                          ),
                        ),
                      ),
                      if (active)
                        const Icon(
                          Icons.check,
                          size: 13,
                          color: AppColors.secondaryGold,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    ],
  );
}

class AdditionalNotesField extends StatelessWidget {
  const AdditionalNotesField({
    super.key,
    required this.value,
    required this.onChanged,
  });
  final String value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => Container(
    height: 100,
    padding: const EdgeInsets.symmetric(horizontal: 11),
    decoration: BoxDecoration(
      color: AppColors.inputBackground,
      border: Border.all(color: AppColors.border),
      borderRadius: BorderRadius.circular(9),
    ),
    child: TextFormField(
      initialValue: value,
      onChanged: onChanged,
      maxLines: null,
      expands: true,
      textAlign: TextAlign.right,
      textAlignVertical: TextAlignVertical.top,
      style: AppTextStyles.textMedium.copyWith(
        color: AppColors.text,
        fontSize: 11,
      ),
      decoration: InputDecoration(
        border: InputBorder.none,
        hintText: context.l10n.additionalNotesHint,
        hintStyle: AppTextStyles.textMedium.copyWith(
          color: AppColors.inputText,
          fontSize: 11,
        ),
      ),
    ),
  );
}

class _Label extends StatelessWidget {
  const _Label(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Text(
    text,
    style: AppTextStyles.textMedium.copyWith(
      color: AppColors.text,
      fontSize: 15,
    ),
  );
}
