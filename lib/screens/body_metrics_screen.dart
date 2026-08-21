import 'package:flutter/material.dart';
import '../services/xp_service.dart';
import '../theme/app_theme.dart';

class BodyMetricsScreen
    extends StatefulWidget {
  const BodyMetricsScreen({super.key});

  @override
  State<BodyMetricsScreen>
  createState() =>
      _BodyMetricsScreenState();
}

class _BodyMetricsScreenState
    extends State<BodyMetricsScreen> {
  final _xpService = XpService();
  final _weightCtrl =
      TextEditingController();
  final _heightCtrl =
      TextEditingController();
  final _ageCtrl =
      TextEditingController();
  String _gender = 'Male';

  double? _bmi;
  double? _bodyFat;
  String _category = '';
  Color _categoryColor =
      AppTheme.textSecondary;

  @override
  void initState() {
    super.initState();
    _loadSaved();
  }

  Future<void> _loadSaved() async {
    await _xpService.init();
    final w = _xpService.weight;
    final h = _xpService.height;
    final a = _xpService.age;
    final g = _xpService.gender;

    if (w != null)
      _weightCtrl.text = w
          .toStringAsFixed(1);
    if (h != null)
      _heightCtrl.text = h
          .toStringAsFixed(1);
    if (a != null)
      _ageCtrl.text = a.toString();
    if (g != null) _gender = g;

    if (w != null &&
        h != null &&
        a != null) {
      _calculate();
    }
  }

  void _calculate() {
    final weight = double.tryParse(
      _weightCtrl.text,
    );
    final height = double.tryParse(
      _heightCtrl.text,
    );
    final age = int.tryParse(
      _ageCtrl.text,
    );

    if (weight == null ||
        height == null ||
        height == 0 ||
        age == null)
      return;

    final bmi =
        weight /
        ((height / 100) *
            (height / 100));
    double bf;
    if (_gender == 'Male') {
      bf =
          (1.20 * bmi) +
          (0.23 * age) -
          16.2;
    } else {
      bf =
          (1.20 * bmi) +
          (0.23 * age) -
          5.4;
    }

    Color catColor;
    String cat;
    if (bmi < 18.5) {
      cat = 'Underweight';
      catColor = Colors.blue;
    } else if (bmi < 25) {
      cat = 'Normal';
      catColor = AppTheme.success;
    } else if (bmi < 30) {
      cat = 'Overweight';
      catColor = AppTheme.warning;
    } else {
      cat = 'Obese';
      catColor = AppTheme.error;
    }

    setState(() {
      _bmi = bmi;
      _bodyFat = bf;
      _category = cat;
      _categoryColor = catColor;
    });
  }

  Future<void> _save() async {
    final weight = double.tryParse(
      _weightCtrl.text,
    );
    final height = double.tryParse(
      _heightCtrl.text,
    );
    final age = int.tryParse(
      _ageCtrl.text,
    );

    if (weight == null ||
        height == null ||
        age == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        const SnackBar(
          content: Text(
            'Please fill all fields correctly',
          ),
        ),
      );
      return;
    }

    await _xpService.saveBodyMetrics(
      weight: weight,
      height: height,
      age: age,
      gender: _gender,
    );

    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
        const SnackBar(
          content: Text(
            'Body metrics saved',
          ),
        ),
      );
    }
  }

  @override
  void dispose() {
    _weightCtrl.dispose();
    _heightCtrl.dispose();
    _ageCtrl.dispose();
    super.dispose();
  }

  Widget _input(
    String label,
    TextEditingController ctrl,
    TextInputType type,
    IconData icon,
    String suffix,
  ) {
    return TextField(
      controller: ctrl,
      keyboardType: type,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 16,
      ),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(
          color: AppTheme.textMuted,
          fontSize: 14,
        ),
        prefixIcon: Icon(
          icon,
          color: AppTheme.accent,
          size: 20,
        ),
        suffixText: suffix,
        suffixStyle: const TextStyle(
          color: AppTheme.textMuted,
        ),
        filled: true,
        fillColor: AppTheme.surface,
        contentPadding:
            const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
        border: OutlineInputBorder(
          borderRadius:
              BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
      onChanged: (_) => _calculate(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final h =
        double.tryParse(
          _heightCtrl.text,
        ) ??
        170;

    return Scaffold(
      backgroundColor: AppTheme.bg,
      appBar: AppBar(
        backgroundColor:
            Colors.transparent,
        elevation: 0,
        title: const Text(
          'Body Metrics',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(
          AppTheme.padding,
        ),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            // Input Card
            Container(
              padding:
                  const EdgeInsets.all(
                    20,
                  ),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius:
                    BorderRadius.circular(
                      AppTheme
                          .borderRadius,
                    ),
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                children: [
                  const Text(
                    'Your Details',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight:
                          FontWeight
                              .bold,
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  _input(
                    'Weight',
                    _weightCtrl,
                    TextInputType
                        .number,
                    Icons
                        .monitor_weight_outlined,
                    'kg',
                  ),
                  const SizedBox(
                    height: 14,
                  ),
                  _input(
                    'Height',
                    _heightCtrl,
                    TextInputType
                        .number,
                    Icons.height,
                    'cm',
                  ),
                  const SizedBox(
                    height: 14,
                  ),
                  _input(
                    'Age',
                    _ageCtrl,
                    TextInputType
                        .number,
                    Icons.cake_outlined,
                    'yrs',
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    children: ['Male', 'Female'].map((
                      g,
                    ) {
                      final selected =
                          g == _gender;
                      return Expanded(
                        child: Padding(
                          padding:
                              EdgeInsets.only(
                                right:
                                    g ==
                                        'Male'
                                    ? 8
                                    : 0,
                              ),
                          child: GestureDetector(
                            onTap: () {
                              setState(
                                () => _gender =
                                    g,
                              );
                              _calculate();
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical:
                                    14,
                              ),
                              decoration: BoxDecoration(
                                color:
                                    selected
                                    ? AppTheme.accent
                                    : AppTheme.surfaceLight,
                                borderRadius:
                                    BorderRadius.circular(
                                      12,
                                    ),
                              ),
                              child: Center(
                                child: Text(
                                  g,
                                  style: TextStyle(
                                    color:
                                        selected
                                        ? Colors.white
                                        : AppTheme.textSecondary,
                                    fontWeight:
                                        FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Results Card
            if (_bmi != null)
              Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.all(
                      20,
                    ),
                decoration: BoxDecoration(
                  color:
                      AppTheme.surface,
                  borderRadius:
                      BorderRadius.circular(
                        AppTheme
                            .borderRadius,
                      ),
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                  children: [
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,
                      children: [
                        const Text(
                          'Results',
                          style: TextStyle(
                            fontSize:
                                18,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                        Container(
                          padding:
                              const EdgeInsets.symmetric(
                                horizontal:
                                    10,
                                vertical:
                                    4,
                              ),
                          decoration: BoxDecoration(
                            color: _categoryColor
                                .withOpacity(
                                  0.15,
                                ),
                            borderRadius:
                                BorderRadius.circular(
                                  20,
                                ),
                          ),
                          child: Text(
                            _category,
                            style: TextStyle(
                              color:
                                  _categoryColor,
                              fontWeight:
                                  FontWeight
                                      .bold,
                              fontSize:
                                  13,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    _resultRow(
                      'BMI',
                      _bmi!
                          .toStringAsFixed(
                            1,
                          ),
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    _resultRow(
                      'Body Fat',
                      '${_bodyFat!.toStringAsFixed(1)}%',
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    _resultRow(
                      'Ideal Weight',
                      '${(_bmi! < 25 ? 24.9 * (h / 100) * (h / 100) : 18.5 * (h / 100) * (h / 100)).toStringAsFixed(1)} kg',
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    ClipRRect(
                      borderRadius:
                          BorderRadius.circular(
                            6,
                          ),
                      child: LinearProgressIndicator(
                        value:
                            (_bmi!.clamp(
                                  15.0,
                                  35.0,
                                ) -
                                15) /
                            20,
                        minHeight: 8,
                        backgroundColor:
                            AppTheme
                                .surfaceLight,
                        valueColor:
                            AlwaysStoppedAnimation(
                              _categoryColor,
                            ),
                      ),
                    ),
                    const SizedBox(
                      height: 8,
                    ),
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,
                      children: const [
                        Text(
                          '15',
                          style: TextStyle(
                            color: AppTheme
                                .textMuted,
                            fontSize:
                                11,
                          ),
                        ),
                        Text(
                          '35',
                          style: TextStyle(
                            color: AppTheme
                                .textMuted,
                            fontSize:
                                11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      AppTheme.accent,
                  foregroundColor:
                      Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(
                          12,
                        ),
                  ),
                ),
                child: const Text(
                  'Save Metrics',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _resultRow(
    String label,
    String value,
  ) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment
              .spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color:
                AppTheme.textSecondary,
            fontSize: 15,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}
