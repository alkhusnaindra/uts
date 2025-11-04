import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class Menu3Page extends StatefulWidget {
  const Menu3Page({super.key});

  @override
  State<Menu3Page> createState() => _Menu3PageState();
}

class _Menu3PageState extends State<Menu3Page> {
  String _display = '0'; // angka yang ditampilkan
  String _expression = ''; // ekspresi yang akan dihitung

  // fungsi ketika tombol angka ditekan
  void _onPressed(String value) {
    setState(() {
      if (_display == '0') {
        _display = value;
      } else {
        _display += value;
      }
    });
  }

  // fungsi untuk clear
  void _onClear() {
    setState(() {
      _display = '0';
      _expression = '';
    });
  }

  // fungsi untuk delete satu karakter
  void _onDelete() {
    setState(() {
      if (_display.isNotEmpty) {
        _display = _display.substring(0, _display.length - 1);
        if (_display.isEmpty) _display = '0';
      }
    });
  }

  // fungsi untuk menghitung hasil
  void _onEqual() {
    try {
      Parser p = Parser();
      Expression exp = p.parse(_display.replaceAll('×', '*').replaceAll('÷', '/'));
      ContextModel cm = ContextModel();
      double eval = exp.evaluate(EvaluationType.REAL, cm);
      setState(() {
        _display = eval.toString();
      });
    } catch (e) {
      setState(() {
        _display = 'Error';
      });
    }
  }

  Widget _buildButton(String text, {Color? color, Color? textColor, Function()? onPressed}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      child: ElevatedButton(
        onPressed: onPressed ?? () => _onPressed(text),
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? Colors.grey[200],
          foregroundColor: textColor ?? Colors.black,
          padding: const EdgeInsets.all(22),
          shape: const CircleBorder(),
          elevation: 0,
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Menu 3 - Kalkulator'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // tampilan hasil
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                _display,
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 30),

            Expanded(
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // baris angka
                    for (var row in [
                      ['7', '8', '9', '÷'],
                      ['4', '5', '6', '×'],
                      ['1', '2', '3', '-'],
                      ['C', '0', '=', '+'],
                    ])
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: row.map((btn) {
                          if (btn == 'C') {
                            return _buildButton(
                              btn,
                              color: Colors.redAccent,
                              textColor: Colors.white,
                              onPressed: _onClear,
                            );
                          } else if (btn == '=') {
                            return _buildButton(
                              btn,
                              color: Colors.blueAccent,
                              textColor: Colors.white,
                              onPressed: _onEqual,
                            );
                          } else if (['÷', '×', '-', '+'].contains(btn)) {
                            return _buildButton(
                              btn,
                              color: Colors.orangeAccent,
                              textColor: Colors.white,
                            );
                          } else {
                            return _buildButton(btn);
                          }
                        }).toList(),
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
