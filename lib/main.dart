import 'package:flutter/material.dart';

void main() => runApp(CalculatorApp());

class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculator',
      theme: ThemeData.dark(),
      home: Calculator(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class Calculator extends StatefulWidget {
  @override
  _CalculatorState createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  String display = '0';
  String firstNum = '';
  String operator = '';
  bool shouldResetDisplay = false;

  void buttonPressed(String value) {
    setState(() {
      if (value == 'C') {
        display = '0';
        firstNum = '';
        operator = '';
        shouldResetDisplay = false;
      } else if (value == '±') {
        if (display != '0' && display != 'Error') {
          if (display.startsWith('-')) {
            display = display.substring(1);
          } else {
            display = '-' + display;
          }
        }
      } else if (value == '%') {
        if (display != 'Error') {
          double num = double.parse(display);
          display = (num / 100).toString();
        }
      } else if (value == '+' || value == '-' || value == '×' || value == '÷') {
        firstNum = display;
        operator = value;
        shouldResetDisplay = true;
      } else if (value == '=') {
        if (firstNum.isNotEmpty && operator.isNotEmpty) {
          double num1 = double.parse(firstNum);
          double num2 = double.parse(display);
          double result = 0;

          if (operator == '+') {
            result = num1 + num2;
          } else if (operator == '-') {
            result = num1 - num2;
          } else if (operator == '×') {
            result = num1 * num2;
          } else if (operator == '÷') {
            if (num2 == 0) {
              display = 'Error';
              firstNum = '';
              operator = '';
              shouldResetDisplay = true;
              return;
            }
            result = num1 / num2;
          }

          if (result == result.toInt()) {
            display = result.toInt().toString();
          } else {
            display = result.toString();
          }

          firstNum = '';
          operator = '';
          shouldResetDisplay = true;
        }
      } else if (value == '.') {
        if (!display.contains('.')) {
          display += '.';
        }
      } else {
        if (shouldResetDisplay || display == '0' || display == 'Error') {
          display = value;
          shouldResetDisplay = false;
        } else {
          display += value;
        }
      }
    });
  }

  Widget buildButton(String text, {Color? color, Color? textColor}) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.all(8.0),
        child: ElevatedButton(
          onPressed: () => buttonPressed(text),
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? Color(0xFF424242),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            padding: EdgeInsets.all(24),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 24,
              color: textColor ?? Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF2C3E50),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 2,
              child: Container(
                padding: EdgeInsets.all(24),
                alignment: Alignment.bottomRight,
                child: Text(
                  display,
                  style: TextStyle(
                    fontSize: 48,
                    color: Color(0xFF4ECDC4),
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 5,
              child: Container(
                padding: EdgeInsets.all(8),
                child: Column(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          buildButton('C', color: Color(0xFF7B68EE)),
                          buildButton('±', color: Color(0xFF7B68EE)),
                          buildButton('%', color: Color(0xFF7B68EE)),
                          buildButton('÷', color: Color(0xFF7B68EE)),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          buildButton('7'),
                          buildButton('8'),
                          buildButton('9'),
                          buildButton('×', color: Color(0xFF7B68EE)),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          buildButton('4'),
                          buildButton('5'),
                          buildButton('6'),
                          buildButton('-', color: Color(0xFF7B68EE)),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          buildButton('1'),
                          buildButton('2'),
                          buildButton('3'),
                          buildButton('+', color: Color(0xFF7B68EE)),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          buildButton('0'),
                          buildButton('.'),
                          buildButton('=', color: Color(0xFF7B68EE)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
