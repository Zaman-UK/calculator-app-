import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../view_models/calculator_viewmodel.dart';

import '../widgets/calc_button.dart';

class CalculatorView extends StatelessWidget {
  const CalculatorView({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<CalculatorViewModel>();

    final buttons = [
      "7",
      "8",
      "9",
      "÷",
      "4",
      "5",
      "6",
      "×",
      "1",
      "2",
      "3",
      "-",
      "0",
      ".",
      "=",
      "+",
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          // 🔹 Display
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(24),
              alignment: Alignment.bottomRight,
              child: Text(
                vm.display,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 50,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),

          // 🔹 Buttons Area
          Expanded(
            flex: 2,
            child: Column(

              children: [
                // GRID BUTTONS
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: buttons.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,

                    ),
                    itemBuilder: (context, index) {
                      final text = buttons[index];
                      return CalcButton(
                        text: text,
                        color: "+-×÷=".contains(text)
                            ? Colors.orange
                            : Colors.grey.shade800,
                        onPressed: () => vm.onButtonPressed(text),
                      );
                    },
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 20),
                  child: SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: CalcButton(
                      text: "C",
                      color: Colors.red,
                      onPressed: () => vm.onButtonPressed("C"),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
