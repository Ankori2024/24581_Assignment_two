import 'package:flutter/material.dart';

import 'theme/app_theme.dart';

enum _KeyKind { number, operator, utility, equals }

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _entry = '0'; // number currently shown / being typed
  String _history = ''; // small expression line above the display
  double? _accumulator;
  String? _operator;
  bool _fresh = true; // next digit replaces _entry instead of appending

  double get _value => double.tryParse(_entry) ?? 0;

  /// Formats [v] without a trailing `.0` (e.g. `4`, not `4.0`).
  String _fmt(double v) {
    if (!v.isFinite) return 'Error';
    if (v == v.roundToDouble() && v.abs() < 1e15) return v.toInt().toString();
    var s = v.toStringAsFixed(8);
    if (s.contains('.')) {
      s = s.replaceAll(RegExp(r'0+$'), '');
      if (s.endsWith('.')) s = s.substring(0, s.length - 1);
    }
    return s;
  }

  double? _compute(double a, String op, double b) {
    switch (op) {
      case '+':
        return a + b;
      case '−':
        return a - b;
      case '×':
        return a * b;
      case '÷':
        return b == 0 ? null : a / b;
    }
    return null;
  }

  void _onPressed(String key) {
    setState(() {
      if (key == 'C') {
        _entry = '0';
        _history = '';
        _accumulator = null;
        _operator = null;
        _fresh = true;
      } else if (key == '⌫') {
        if (_fresh || _entry == 'Error') return;
        _entry = _entry.length > 1 ? _entry.substring(0, _entry.length - 1) : '0';
        if (_entry == '-' || _entry.isEmpty) _entry = '0';
      } else if (key == '±') {
        if (_entry == '0' || _entry == 'Error') return;
        _entry = _entry.startsWith('-') ? _entry.substring(1) : '-$_entry';
      } else if (key == '%') {
        _entry = _fmt(_value / 100);
        _fresh = false;
      } else if (key == '=') {
        if (_operator == null || _accumulator == null) return;
        final b = _value;
        final result = _compute(_accumulator!, _operator!, b);
        _history = '${_fmt(_accumulator!)} $_operator ${_fmt(b)} =';
        _entry = result == null ? 'Error' : _fmt(result);
        _accumulator = null;
        _operator = null;
        _fresh = true;
      } else if (['+', '−', '×', '÷'].contains(key)) {
        var current = _value;
        // Chain pending operations: 2 + 3 + 4 = -> pressing the 2nd '+' solves 2 + 3.
        if (_accumulator != null && _operator != null && !_fresh) {
          final result = _compute(_accumulator!, _operator!, current);
          if (result == null) {
            _entry = 'Error';
            _history = '';
            _accumulator = null;
            _operator = null;
            _fresh = true;
            return;
          }
          current = result;
        }
        _accumulator = current;
        _operator = key;
        _entry = _fmt(current);
        _history = '${_fmt(current)} $key';
        _fresh = true;
      } else {
        // Digits and decimal point.
        if (_fresh || _entry == 'Error') {
          _entry = key == '.' ? '0.' : key;
          _fresh = false;
          return;
        }
        if (key == '.' && _entry.contains('.')) return;
        if (_entry.replaceAll('-', '').length >= 12) return;
        if (_entry == '0') {
          _entry = key == '.' ? '0.' : key;
        } else if (_entry == '-0') {
          _entry = key == '.' ? '-0.' : '-$key';
        } else {
          _entry += key;
        }
      }
    });
  }

  Widget _buildKey(String label, _KeyKind kind) {
    final isEquals = kind == _KeyKind.equals;
    final Color bg;
    final Color fg;
    switch (kind) {
      case _KeyKind.number:
        bg = AppColors.deepLight;
        fg = AppColors.white;
        break;
      case _KeyKind.operator:
        // ignore: deprecated_member_use
        bg = AppColors.primary.withOpacity(0.22);
        // ignore: deprecated_member_use
        fg = AppColors.primaryLight.withOpacity(0.95);
        break;
      case _KeyKind.utility:
        bg = AppColors.white24;
        fg = AppColors.white70;
        break;
      case _KeyKind.equals:
        bg = Colors.transparent;
        fg = AppColors.white;
        break;
    }

    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          color: isEquals ? null : bg,
          gradient: isEquals ? AppColors.gradientVertical : null,
          boxShadow: isEquals ? primaryShadow : null,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            onTap: () => _onPressed(label),
            child: Center(
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight:
                      kind == _KeyKind.number ? FontWeight.w500 : FontWeight.bold,
                  color: kind == _KeyKind.utility && label == 'C'
                      ? AppColors.primaryLight
                      : fg,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRow(List<(String, _KeyKind)> keys) {
    return Expanded(
      child: Row(
        children: [
          for (var i = 0; i < keys.length; i++) ...[
            if (i > 0) const SizedBox(width: AppSpacing.md),
            _buildKey(keys[i].$1, keys[i].$2),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.deep,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text(
          'Calculator',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.gradient),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.lg,
              AppSpacing.md,
              AppSpacing.lg,
              AppSpacing.lg,
            ),
            child: Column(
              children: [
                // Display
                Expanded(
                  flex: 2,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          _history,
                          style: const TextStyle(
                            fontSize: 16,
                            color: AppColors.white70,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerRight,
                          child: Text(
                            _entry,
                            maxLines: 1,
                            style: const TextStyle(
                              fontSize: 56,
                              fontWeight: FontWeight.w600,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                // Keypad
                Expanded(
                  flex: 4,
                  child: Column(
                    children: [
                      _buildRow(const [
                        ('C', _KeyKind.utility),
                        ('⌫', _KeyKind.utility),
                        ('%', _KeyKind.utility),
                        ('÷', _KeyKind.operator),
                      ]),
                      const SizedBox(height: AppSpacing.md),
                      _buildRow(const [
                        ('7', _KeyKind.number),
                        ('8', _KeyKind.number),
                        ('9', _KeyKind.number),
                        ('×', _KeyKind.operator),
                      ]),
                      const SizedBox(height: AppSpacing.md),
                      _buildRow(const [
                        ('4', _KeyKind.number),
                        ('5', _KeyKind.number),
                        ('6', _KeyKind.number),
                        ('−', _KeyKind.operator),
                      ]),
                      const SizedBox(height: AppSpacing.md),
                      _buildRow(const [
                        ('1', _KeyKind.number),
                        ('2', _KeyKind.number),
                        ('3', _KeyKind.number),
                        ('+', _KeyKind.operator),
                      ]),
                      const SizedBox(height: AppSpacing.md),
                      _buildRow(const [
                        ('±', _KeyKind.number),
                        ('0', _KeyKind.number),
                        ('.', _KeyKind.number),
                        ('=', _KeyKind.equals),
                      ]),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
