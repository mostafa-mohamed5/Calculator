import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodel/calculator_viewmodel.dart';

class CalculatorView extends StatelessWidget {
  const CalculatorView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CalculatorViewModel(),
      child: Scaffold(
        backgroundColor: const Color(0xFF0F1724),
        body: SafeArea(
          child: Column(
            children: [
              // Display
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                alignment: Alignment.bottomRight,
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Consumer<CalculatorViewModel>(
                  builder: (context, viewModel, _) {
                    return Text(
                      viewModel.display,
                      style: const TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    );
                  },
                ),
              ),

              const Spacer(),

              // Buttons at bottom
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: Consumer<CalculatorViewModel>(
                  builder: (context, viewModel, _) {
                    return GridView.count(
                      shrinkWrap: true,
                      crossAxisCount: 4,
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      children: [
                        _btn('7', () => viewModel.inputNumber('7')),
                        _btn('8', () => viewModel.inputNumber('8')),
                        _btn('9', () => viewModel.inputNumber('9')),
                        _btn('/', () => viewModel.setOperation('/'), color: Colors.orange),

                        _btn('4', () => viewModel.inputNumber('4')),
                        _btn('5', () => viewModel.inputNumber('5')),
                        _btn('6', () => viewModel.inputNumber('6')),
                        _btn('*', () => viewModel.setOperation('*'), color: Colors.orange),

                        _btn('1', () => viewModel.inputNumber('1')),
                        _btn('2', () => viewModel.inputNumber('2')),
                        _btn('3', () => viewModel.inputNumber('3')),
                        _btn('-', () => viewModel.setOperation('-'), color: Colors.orange),

                        _btn('0', () => viewModel.inputNumber('0')),
                        _btn('.', () => viewModel.inputNumber('.')),
                        _btn('C', () => viewModel.clear(), color: Colors.red),
                        _btn('+', () => viewModel.setOperation('+'), color: Colors.orange),

                        _btn('=', () => viewModel.calculateResult(), color: Colors.green),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _btn(String label, VoidCallback onPressed, {Color color = const Color(0xFF1F2937)}) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: EdgeInsets.zero,
        elevation: 4,
      ),
      child: Center(
        child: Text(
          label,
          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }
}
