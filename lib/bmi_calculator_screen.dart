import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class BmiCalculatorScreen extends StatefulWidget {
  const BmiCalculatorScreen({Key? key}) : super(key: key);

  @override
  _BmiCalculatorScreenState createState() => _BmiCalculatorScreenState();
}

class _BmiCalculatorScreenState extends State<BmiCalculatorScreen> {
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  String _selectedGender = 'Male';
  double _bmiResult = 0.0;
  String _bmiCategory = '';

  void _calculateBmi() {
    final double height = double.tryParse(_heightController.text) ?? 0.0;
    final double weight = double.tryParse(_weightController.text) ?? 0.0;

    if (height > 0 && weight > 0) {
      // BMI formula: weight (kg) / (height (m) * height (m))
      // Assuming height is in cm, convert to meters
      final double heightInMeters = height / 100;
      setState(() {
        _bmiResult = weight / (heightInMeters * heightInMeters);
        _determineBmiCategory();
      });
    } else {
      setState(() {
        _bmiResult = 0.0;
        _bmiCategory = '';
      });
    }
  }

  void _determineBmiCategory() {
    if (_bmiResult < 18.5) {
      _bmiCategory = 'Underweight';
    } else if (_bmiResult >= 18.5 && _bmiResult < 25.0) {
      _bmiCategory = 'Normal';
    } else {
      _bmiCategory = 'Overweight';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BMI Calculator')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            TextField(
              controller: _heightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Height (cm)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16.0),
            TextField(
              controller: _weightController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Weight (kg)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16.0),
            TextField(
              controller: _ageController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Age',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16.0),
            DropdownButtonFormField<String>(
              value: _selectedGender,
              items: <String>['Male', 'Female', 'Other'].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  setState(() {
                    _selectedGender = newValue;
                  });
                }
              },
              decoration: const InputDecoration(
                labelText: 'Gender',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24.0),
            ElevatedButton(
              onPressed: _calculateBmi,
              child: const Text('Calculate BMI'),
            ),
            const SizedBox(height: 24.0),
            if (_bmiResult > 0) ...[
              Center(
                child: Text(
                  'Your BMI: ${_bmiResult.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
              const SizedBox(height: 16.0),
              Text(
                'Category: $_bmiCategory',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 100.0), // Added space here
              SizedBox(
                height: 200,
                child: BarChart(
                  BarChartData(
                    alignment: BarChartAlignment.spaceAround,
                    maxY: 30, // Adjust based on typical BMI ranges
                    barGroups: [
                      BarChartGroupData(
                        x: 0,
                        barRods: [
                          BarChartRodData(
                            toY: 18.5,
                            color: Colors.blue,
                            width: 20,
                          ),
                        ],
                        showingTooltipIndicators: [0],
                      ),
                      BarChartGroupData(
                        x: 1,
                        barRods: [
                          BarChartRodData(
                            toY: 25,
                            color: Colors.green,
                            width: 20,
                          ),
                        ],
                        showingTooltipIndicators: [0],
                      ),
                      BarChartGroupData(
                        x: 2,
                        barRods: [
                          BarChartRodData(
                            toY: 30, // Representing above 25
                            color: Colors.red,
                            width: 20,
                          ),
                        ],
                        showingTooltipIndicators: [0],
                      ),
                      BarChartGroupData(
                        x: 3,
                        barRods: [
                          BarChartRodData(
                            toY: _bmiResult,
                            color: Colors
                                .orangeAccent, // Color for the calculated BMI
                            width: 20,
                          ),
                        ],
                        showingTooltipIndicators: [0],
                      ),
                    ],
                    titlesData: FlTitlesData(
                      leftTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      bottomTitles: AxisTitles(
                        sideTitles: SideTitles(
                          showTitles: true,
                          getTitlesWidget: (value, meta) {
                            switch (value.toInt()) {
                              case 0:
                                return SideTitleWidget(
                                  meta: meta,
                                  child: const Text('Underweight'),
                                );
                              case 1:
                                return SideTitleWidget(
                                  meta: meta,
                                  child: const Text('Normal'),
                                );
                              case 2:
                                return SideTitleWidget(
                                  meta: meta,
                                  child: const Text('Overweight'),
                                );
                              case 3:
                                return SideTitleWidget(
                                  meta: meta,
                                  child: const Text('You'),
                                );
                              default:
                                return SideTitleWidget(
                                  meta: meta,
                                  child: SizedBox(),
                                );
                            }
                          },
                          reservedSize: 30,
                        ),
                      ),
                      topTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                      rightTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false),
                      ),
                    ),
                    borderData: FlBorderData(show: false),
                    gridData: FlGridData(show: false),
                    barTouchData: BarTouchData(enabled: false),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    _ageController.dispose();
    super.dispose();
  }
}
