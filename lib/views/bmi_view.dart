import 'package:flutter/material.dart';

class Bmi extends StatefulWidget {
  const Bmi({super.key});

  @override
  State<Bmi> createState() => _BmiState();
}

enum UnitSystem { metric, imperial }

class _BmiState extends State<Bmi> {
  final displayHeight = TextEditingController();
  final displayWeight = TextEditingController();

  double? _bmi;
  UnitSystem _unit = UnitSystem.imperial;
  String? _category;
  String? _advice;
  Color? _categoryColor;

  @override
  void dispose() {
    displayHeight.dispose();
    displayWeight.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Height input field with icon and label
          TextField(
            decoration: InputDecoration(
              label: Text('Height'),
              labelStyle: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.grey[700],
              ),
              hintText: _unit == UnitSystem.metric ? "e.g., 170" : "e.g., 69",
              suffixText: _unit == UnitSystem.metric ? "cm" : "in",
              suffixStyle: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue[700],
              ),
              prefixIcon: Icon(Icons.height, color: Colors.blue[700]),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[400]!, width: 1.5),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.blue[700]!, width: 2),
              ),
            ),
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            controller: displayHeight,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 20),

          // Weight input field with icon and label
          TextField(
            decoration: InputDecoration(
              labelText: 'Weight',
              labelStyle: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.grey[700],
              ),
              hintText: _unit == UnitSystem.metric ? "e.g., 70" : "e.g., 158",
              suffixText: _unit == UnitSystem.metric ? "kg" : "lb",
              suffixStyle: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.blue[700],
              ),
              prefixIcon: Icon(Icons.monitor_weight, color: Colors.blue[700]),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[400]!, width: 1.5),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.blue[700]!, width: 2),
              ),
            ),
            keyboardType: TextInputType.numberWithOptions(decimal: true),
            controller: displayWeight,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 24),

          // BMI Result Display (conditionally shown)
          if (_bmi != null) ...[
            Container(
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    _categoryColor?.withOpacity(0.15) ?? Colors.grey[200]!,
                    _categoryColor?.withOpacity(0.05) ?? Colors.grey[100]!,
                  ],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _categoryColor?.withOpacity(0.3) ?? Colors.grey[300]!,
                  width: 2,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    'Your BMI',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                      letterSpacing: 1,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    _bmi!.toStringAsFixed(1),
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 56,
                      color: _categoryColor,
                      height: 1.1,
                    ),
                  ),
                  SizedBox(height: 12),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: _categoryColor,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color:
                              _categoryColor?.withOpacity(0.3) ??
                              Colors.transparent,
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      _category?.toUpperCase() ?? '',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Container(
                    padding: EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: _categoryColor,
                          size: 22,
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            _advice ?? '',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[800],
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
          ],

          // Unit selection chips
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ChoiceChip(
                label: Text('Metric'),
                avatar: Icon(
                  Icons.straighten,
                  size: 18,
                  color: _unit == UnitSystem.metric
                      ? Colors.white
                      : Colors.grey[600],
                ),
                selected: _unit == UnitSystem.metric,
                selectedColor: Colors.blue[700],
                backgroundColor: Colors.white,
                labelStyle: TextStyle(
                  color: _unit == UnitSystem.metric
                      ? Colors.white
                      : Colors.grey[700],
                  fontWeight: FontWeight.w600,
                ),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                onSelected: (selected) {
                  setState(() {
                    _unit = UnitSystem.metric;
                    displayHeight.clear();
                    displayWeight.clear();
                    _bmi = null;
                    _category = null;
                    _advice = null;
                    _categoryColor = null;
                  });
                },
              ),
              SizedBox(width: 12),
              ChoiceChip(
                label: Text('Imperial'),
                avatar: Icon(
                  Icons.straighten,
                  size: 18,
                  color: _unit == UnitSystem.imperial
                      ? Colors.white
                      : Colors.grey[600],
                ),
                selected: _unit == UnitSystem.imperial,
                selectedColor: Colors.blue[700],
                backgroundColor: Colors.white,
                labelStyle: TextStyle(
                  color: _unit == UnitSystem.imperial
                      ? Colors.white
                      : Colors.grey[700],
                  fontWeight: FontWeight.w600,
                ),
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                onSelected: (selected) {
                  setState(() {
                    _unit = UnitSystem.imperial;
                    displayHeight.clear();
                    displayWeight.clear();
                    _bmi = null;
                    _category = null;
                    _advice = null;
                    _categoryColor = null;
                  });
                },
              ),
            ],
          ),
          SizedBox(height: 24),

          // Calculate button
          ElevatedButton(
            onPressed: _calculateBMI,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue[700],
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 3,
              shadowColor: Colors.blue[700]?.withOpacity(0.4),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.calculate, size: 24),
                SizedBox(width: 10),
                Text(
                  'Calculate BMI',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _calculateBMI() {
    double? h = double.tryParse(displayHeight.text.trim());
    double? w = double.tryParse(displayWeight.text.trim());

    if (h == null || w == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.error_outline, color: Colors.white),
              SizedBox(width: 10),
              Expanded(
                child: Text("Please enter valid numbers for height and weight"),
              ),
            ],
          ),
          backgroundColor: Colors.red[700],
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
      return;
    }

    if (h <= 0 || w <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.error_outline, color: Colors.white),
              SizedBox(width: 10),
              Expanded(child: Text("Values must be greater than 0")),
            ],
          ),
          backgroundColor: Colors.red[700],
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
      return;
    }

    double calculatedBmi;
    if (_unit == UnitSystem.metric) {
      final double heightM = h / 100.0;
      calculatedBmi = w / (heightM * heightM);
    } else {
      calculatedBmi = (w / (h * h)) * 703;
    }

    String category;
    String advice;
    Color categoryColor;

    if (calculatedBmi < 18.5) {
      category = "Underweight";
      advice = "Consider a balanced diet and strength training";
      categoryColor = Colors.blue[600]!;
    } else if (calculatedBmi >= 18.5 && calculatedBmi < 25) {
      category = "Normal Weight";
      advice = "Great! Maintain your healthy lifestyle.";
      categoryColor = Colors.green[600]!;
    } else if (calculatedBmi >= 25 && calculatedBmi < 30) {
      category = "Overweight";
      advice = "Try regular exercise and watch portion sizes.";
      categoryColor = Colors.orange[600]!;
    } else {
      category = "Obese";
      advice = "Consider consulting a healthcare professional.";
      categoryColor = Colors.red[600]!;
    }

    setState(() {
      _bmi = calculatedBmi;
      _category = category;
      _advice = advice;
      _categoryColor = categoryColor;
    });
  }
}
