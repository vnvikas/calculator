import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: Colors.transparent),
      home: const CalculatorPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});
  @override
  _CalculatorPageState createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _input = '';
  String _result = '';

  void _onPressed(String value) {
    setState(() {
      if (value == 'C') {
        _input = '';
        _result = '';
      } else if (value == '⌫') {
        _input = _input.isNotEmpty ? _input.substring(0, _input.length - 1) : '';
      } else if (value == '=') {
        try {
          Parser p = Parser();
          Expression exp = p.parse(_input.replaceAll('×', '*').replaceAll('÷', '/'));
          _result = exp.evaluate(EvaluationType.REAL, ContextModel()).toStringAsFixed(2);
        } catch (e) {
          _result = 'Error';
        }
      } else if (value == '%') {
        _input += '/100';
      } else {
        _input += value;
      }
    });
  }

  Widget _buildButton(String value, {Color color = Colors.white10, Color textColor = Colors.white}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          onPressed: () => _onPressed(value),
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: textColor,
            elevation: 5,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            padding: const EdgeInsets.all(20),
            shadowColor: Colors.black26,
          ),
          child: Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF236F4), Color(0xFF1746F3)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  alignment: Alignment.bottomRight,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(_input, style: const TextStyle(fontSize: 32, color: Colors.white)),
                      const SizedBox(height: 10),
                      Text(_result, style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold, color: Colors.white)),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.all(8),
                child: Column(
                  children: [
                    Row(children: [
                      _buildButton('C', color: Colors.blueAccent, textColor: Colors.white),
                      _buildButton('⌫', color: Colors.grey, textColor: Colors.white),
                      _buildButton('%', color: Colors.grey, textColor: Colors.white),
                      _buildButton('÷', color: Colors.orange, textColor: Colors.white),
                    ]),
                    Row(children: [
                      _buildButton('7'),
                      _buildButton('8'),
                      _buildButton('9'),
                      _buildButton('×', color: Colors.orange, textColor: Colors.white),
                    ]),
                    Row(children: [
                      _buildButton('4'),
                      _buildButton('5'),
                      _buildButton('6'),
                      _buildButton('-', color: Colors.green, textColor: Colors.white),
                    ]),
                    Row(children: [
                      _buildButton('1'),
                      _buildButton('2'),
                      _buildButton('3'),
                      _buildButton('+', color: Colors.green, textColor: Colors.white),
                    ]),
                    Row(children: [
                      _buildButton('0', color: Colors.white10),
                      _buildButton('.', color: Colors.white10),
                      _buildButton('(', color: Colors.grey, textColor: Colors.white),
                      _buildButton(')', color: Colors.grey, textColor: Colors.white),
                    ]),
                    Row(children: [
                      _buildButton('=', color: Colors.blueAccent, textColor: Colors.white),
                    ]),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}