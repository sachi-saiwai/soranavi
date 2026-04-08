import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/search_condition.dart';

const kPurposeOptions = [
  '自然',
  'グルメ',
  '買い物',
  'アート',
  '歴史',
  'リフレッシュ',
  '体験',
];

const kInterestOptions = [
  'カフェ',
  '温泉',
  '写真',
  '建築',
  'ドライブ',
  '神社仏閣',
  '水族館・動物',
];

const kAreaOptions = [
  '北海道',
  '東北',
  '関東',
  '中部',
  '近畿',
  '中国',
  '四国',
  '九州',
];

typedef OnSubmitSearch = void Function(SearchCondition condition);

class TripInputForm extends StatelessWidget {
  const TripInputForm({
    super.key,
    required this.selectedPurposes,
    required this.selectedInterests,
    required this.onPurposeToggle,
    required this.onInterestToggle,
    required this.area,
    required this.onAreaChanged,
    required this.selectedDate,
    required this.onPickDate,
    required this.departureController,
    required this.budgetController,
    required this.onSubmit,
    required this.formKey,
  });

  final Set<String> selectedPurposes;
  final Set<String> selectedInterests;
  final void Function(String purpose) onPurposeToggle;
  final void Function(String interest) onInterestToggle;
  final String? area;
  final ValueChanged<String?> onAreaChanged;
  final DateTime? selectedDate;
  final VoidCallback onPickDate;
  final TextEditingController departureController;
  final TextEditingController budgetController;
  final VoidCallback onSubmit;
  final GlobalKey<FormState> formKey;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _FormSection(
            icon: Icons.flag_outlined,
            title: '旅行目的',
            subtitle: '複数選べます',
            child: Wrap(
              spacing: 10,
              runSpacing: 10,
              children: kPurposeOptions.map((p) {
                final sel = selectedPurposes.contains(p);
                return FilterChip(
                  label: Text(p),
                  selected: sel,
                  onSelected: (_) => onPurposeToggle(p),
                  selectedColor: scheme.primaryContainer,
                  checkmarkColor: scheme.onPrimaryContainer,
                  labelStyle: theme.textTheme.labelLarge?.copyWith(
                    color: sel ? scheme.onPrimaryContainer : scheme.onSurface,
                    fontWeight: sel ? FontWeight.w600 : FontWeight.w500,
                  ),
                  side: BorderSide(
                    color: sel
                        ? scheme.primary.withValues(alpha: 0.35)
                        : scheme.outline.withValues(alpha: 0.35),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),
          _FormSection(
            icon: Icons.local_offer_outlined,
            title: '趣味・興味タグ',
            subtitle: '1つ以上',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: kInterestOptions.map((t) {
                    final sel = selectedInterests.contains(t);
                    return FilterChip(
                      label: Text(t),
                      selected: sel,
                      onSelected: (_) => onInterestToggle(t),
                      selectedColor: scheme.secondaryContainer,
                      checkmarkColor: scheme.onSecondaryContainer,
                      labelStyle: theme.textTheme.labelLarge?.copyWith(
                        color: sel ? scheme.onSecondaryContainer : scheme.onSurface,
                        fontWeight: sel ? FontWeight.w600 : FontWeight.w500,
                      ),
                      side: BorderSide(
                        color: sel
                            ? scheme.secondary.withValues(alpha: 0.4)
                            : scheme.outline.withValues(alpha: 0.35),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                    );
                  }).toList(),
                ),
                if (selectedInterests.isEmpty) ...[
                  const SizedBox(height: 10),
                  Text(
                    '興味タグを1つ以上選んでください',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.error,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          _FormSection(
            icon: Icons.map_outlined,
            title: '地域',
            subtitle: '大まかなエリア',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: kAreaOptions.map((a) {
                    final sel = area == a;
                    return ChoiceChip(
                      label: Text(
                        a,
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: sel ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                      selected: sel,
                      onSelected: (_) => onAreaChanged(a),
                      selectedColor: scheme.tertiaryContainer,
                      backgroundColor: scheme.surfaceContainerHighest.withValues(alpha: 0.35),
                      labelPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                      side: BorderSide(
                        color: sel
                            ? scheme.tertiary
                            : scheme.outline.withValues(alpha: 0.25),
                      ),
                    );
                  }).toList(),
                ),
                if (area == null || area!.isEmpty) ...[
                  const SizedBox(height: 10),
                  Text(
                    '地域を選んでください',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.error,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          _FormSection(
            icon: Icons.event_outlined,
            title: '日程',
            subtitle: '日帰り・当日以降のみ',
            child: Material(
              color: scheme.surfaceContainerHighest.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(16),
              child: InkWell(
                onTap: onPickDate,
                borderRadius: BorderRadius.circular(16),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
                  child: Row(
                    children: [
                      Icon(Icons.calendar_month_rounded, color: scheme.primary),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          selectedDate == null
                              ? 'タップして日付を選ぶ'
                              : '${selectedDate!.year}年${selectedDate!.month}月${selectedDate!.day}日',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Icon(Icons.chevron_right_rounded, color: scheme.onSurfaceVariant),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _FormSection(
            icon: Icons.route_outlined,
            title: '出発・予算',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: departureController,
                  decoration: const InputDecoration(
                    labelText: '出発地点',
                    hintText: '例：札幌駅周辺、名古屋駅周辺',
                    prefixIcon: Icon(Icons.place_outlined),
                  ),
                  textInputAction: TextInputAction.next,
                  validator: (v) {
                    if (v == null || v.trim().isEmpty) {
                      return '出発地点を入力してください';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: budgetController,
                  decoration: const InputDecoration(
                    labelText: '予算（円）',
                    hintText: '交通費・食費込みの目安',
                    prefixIcon: Icon(Icons.account_balance_wallet_outlined),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  validator: (v) {
                    if (v == null || v.isEmpty) return '予算を入力してください';
                    final n = int.tryParse(v);
                    if (n == null || n <= 0) {
                      return '0円より大きい金額を入力してください';
                    }
                    return null;
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          FilledButton.icon(
            onPressed: onSubmit,
            icon: const Icon(Icons.auto_awesome_rounded),
            label: const Text('モデルコースを提案'),
          ),
        ],
      ),
    );
  }
}

class _FormSection extends StatelessWidget {
  const _FormSection({
    required this.title,
    required this.child,
    this.subtitle,
    this.icon,
  });

  final String title;
  final String? subtitle;
  final IconData? icon;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            scheme.surfaceContainerLow.withValues(alpha: 0.92),
            scheme.surface.withValues(alpha: 0.55),
          ],
        ),
        border: Border.all(color: scheme.outlineVariant.withValues(alpha: 0.55)),
        boxShadow: [
          BoxShadow(
            color: scheme.primary.withValues(alpha: 0.04),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(18, 18, 18, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (icon != null) ...[
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, size: 22, color: scheme.onPrimaryContainer),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.2,
                      ),
                    ),
                    if (subtitle != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: Text(
                          subtitle!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            height: 1.25,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }
}
