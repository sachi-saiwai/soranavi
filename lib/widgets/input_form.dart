import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/search_condition.dart';

const kPurposeOptions = ['自然', 'グルメ', '買い物', 'アート'];
const kInterestOptions = ['カフェ', '温泉', '写真', '建築'];
const kAreaOptions = ['関西', '関東'];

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

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('旅行目的', style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: kPurposeOptions.map((p) {
              final sel = selectedPurposes.contains(p);
              return FilterChip(
                label: Text(p),
                selected: sel,
                onSelected: (_) => onPurposeToggle(p),
              );
            }).toList(),
          ),
          const SizedBox(height: 20),
          Text('興味タグ', style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: kInterestOptions.map((t) {
              final sel = selectedInterests.contains(t);
              return FilterChip(
                label: Text(t),
                selected: sel,
                onSelected: (_) => onInterestToggle(t),
              );
            }).toList(),
          ),
          if (selectedInterests.isEmpty) ...[
            const SizedBox(height: 8),
            Text(
              '興味タグを1つ以上選んでください',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ],
          const SizedBox(height: 20),
          Text('地域', style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: kAreaOptions.map((a) {
              final sel = area == a;
              return ChoiceChip(
                label: Text(a),
                selected: sel,
                onSelected: (_) => onAreaChanged(a),
              );
            }).toList(),
          ),
          if (area == null || area!.isEmpty) ...[
            const SizedBox(height: 8),
            Text(
              '地域を選んでください',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ],
          const SizedBox(height: 16),
          Text('日程（日帰り）', style: theme.textTheme.titleSmall),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            onPressed: onPickDate,
            icon: const Icon(Icons.calendar_today_outlined),
            label: Text(
              selectedDate == null
                  ? '日付を選ぶ'
                  : '${selectedDate!.year}-${selectedDate!.month.toString().padLeft(2, '0')}-${selectedDate!.day.toString().padLeft(2, '0')}',
            ),
          ),
          if (selectedDate != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                '過去日付は選べません',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          const SizedBox(height: 16),
          TextFormField(
            controller: departureController,
            decoration: const InputDecoration(
              labelText: '出発地点',
              hintText: '例：大阪駅周辺、京都駅周辺',
              border: OutlineInputBorder(),
            ),
            textInputAction: TextInputAction.next,
            validator: (v) {
              if (v == null || v.trim().isEmpty) {
                return '出発地点を入力してください';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: budgetController,
            decoration: const InputDecoration(
              labelText: '予算（円）',
              hintText: '交通費・食費込みの目安',
              border: OutlineInputBorder(),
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
          const SizedBox(height: 28),
          FilledButton(
            onPressed: onSubmit,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('モデルコースを提案'),
          ),
        ],
      ),
    );
  }
}
