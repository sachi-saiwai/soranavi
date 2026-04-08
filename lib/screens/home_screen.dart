import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/search_condition.dart';
import '../services/local_storage_service.dart';
import '../widgets/input_form.dart';
import 'result_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.storage});

  final LocalStorageService storage;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _departure = TextEditingController();
  final _budget = TextEditingController();
  final _purposes = <String>{};
  final _interests = <String>{};
  String? _area;
  DateTime? _date;

  @override
  void initState() {
    super.initState();
    _restoreLastSearch();
  }

  String? _normalizeArea(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    if (raw == '関西') return '近畿';
    if (kAreaOptions.contains(raw)) return raw;
    return null;
  }

  Future<void> _restoreLastSearch() async {
    final last = await widget.storage.loadLastSearch();
    if (!mounted || last == null) return;
    setState(() {
      _purposes
        ..clear()
        ..addAll(last.purposes);
      _interests
        ..clear()
        ..addAll(last.interests);
      _area = _normalizeArea(last.area);
      _departure.text = last.departure;
      _budget.text = last.budget > 0 ? '${last.budget}' : '';
      try {
        final d = DateTime.parse(last.date);
        if (!_isPastDay(d)) _date = d;
      } catch (_) {}
    });
  }

  bool _isPastDay(DateTime d) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final t = DateTime(d.year, d.month, d.day);
    return t.isBefore(today);
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final first = DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: _date ?? first,
      firstDate: first,
      lastDate: first.add(const Duration(days: 365)),
    );
    if (picked != null) setState(() => _date = picked);
  }

  void _submit() {
    if (_purposes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('旅行目的を1つ以上選んでください')),
      );
      return;
    }
    if (_interests.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('興味タグを1つ以上選んでください')),
      );
      return;
    }
    if (_area == null || _area!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('地域を選んでください')),
      );
      return;
    }
    if (_date == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('日程を選んでください')),
      );
      return;
    }
    if (_isPastDay(_date!)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('過去日付は選べません')),
      );
      return;
    }
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final budget = int.parse(_budget.text);
    final condition = SearchCondition(
      purposes: _purposes.toList()..sort(),
      interests: _interests.toList()..sort(),
      area: _area!,
      date: _date!.toIso8601String().split('T').first,
      departure: _departure.text.trim(),
      budget: budget,
    );

    widget.storage.saveLastSearch(condition);

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ResultScreen(
          storage: widget.storage,
          condition: condition,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _departure.dispose();
    _budget.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final barWidth = MediaQuery.sizeOf(context).width;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        title: const SizedBox.shrink(),
        flexibleSpace: Container(
          width: barWidth,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFF1E88E5),
                Color(0xFF1565C0),
                Color(0xFF0D47A1),
              ],
              stops: [0.0, 0.45, 1.0],
            ),
          ),
          child: SafeArea(
            bottom: false,
            child: SizedBox(
              width: barWidth,
              height: kToolbarHeight,
              child: Stack(
                alignment: Alignment.center,
                clipBehavior: Clip.none,
                children: [
                  Text(
                    'soranavi',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                        ),
                  ),
                  Positioned.directional(
                    textDirection: Directionality.of(context),
                    end: 4,
                    top: 0,
                    bottom: 0,
                    child: IconButton(
                      tooltip: '履歴',
                      onPressed: () {
                        Navigator.of(context).pushNamed('/history');
                      },
                      icon: const Icon(Icons.history_rounded, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              scheme.primaryContainer.withValues(alpha: 0.45),
              scheme.secondaryContainer.withValues(alpha: 0.22),
              scheme.surface,
            ],
            stops: const [0, 0.38, 1],
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            children: [
              const SizedBox(height: 4),
              Text(
                '天気を味方につける\n日帰りプラン',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w900,
                      height: 1.15,
                      letterSpacing: -0.8,
                    ),
              ),
              const SizedBox(height: 12),
              Text(
                '条件を選ぶと、晴れ向け・雨向けのモデルコースをそれぞれ1件ずつご提案します。',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: scheme.onSurfaceVariant,
                      height: 1.4,
                    ),
              ),
              const SizedBox(height: 26),
              TripInputForm(
                formKey: _formKey,
                selectedPurposes: _purposes,
                selectedInterests: _interests,
                onPurposeToggle: (p) => setState(() {
                  if (_purposes.contains(p)) {
                    _purposes.remove(p);
                  } else {
                    _purposes.add(p);
                  }
                }),
                onInterestToggle: (t) => setState(() {
                  if (_interests.contains(t)) {
                    _interests.remove(t);
                  } else {
                    _interests.add(t);
                  }
                }),
                area: _area,
                onAreaChanged: (v) => setState(() => _area = v),
                selectedDate: _date,
                onPickDate: _pickDate,
                departureController: _departure,
                budgetController: _budget,
                onSubmit: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
