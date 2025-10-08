import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Styled Calculator',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          filled: true,
          fillColor: Colors.deepPurple.shade50,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.deepPurple,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      home: const MyHomePage(title: 'Styled Flutter Calculator'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController num1 = TextEditingController();
  final TextEditingController num2 = TextEditingController();
  final TextEditingController opt = TextEditingController();
  double? result;

  void calculator() {
    try {
      double a = double.parse(num1.text);
      double b = double.parse(num2.text);
      String opr = opt.text.trim();

      double calcResult;

      switch (opr) {
        case '+':
          calcResult = a + b;
          break;
        case '-':
          calcResult = a - b;
          break;
        case '*':
          calcResult = a * b;
          break;
        case '/':
          if (b == 0) {
            _showError('Cannot divide by zero');
            return;
          }
          calcResult = a / b;
          break;
        default:
          _showError('Invalid operator! Use +, -, *, or /');
          return;
      }

      setState(() {
        result = calcResult;
      });
    } catch (e) {
      _showError('Please enter valid numbers');
    }
  }

  void _showError(String message) {
    setState(() {
      result = null;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.redAccent),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.primary,
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 350),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _buildTextField(num1, 'Number 1', 'Enter first number', Icons.looks_one),
                const SizedBox(height: 16),
                _buildTextField(num2, 'Number 2', 'Enter second number', Icons.looks_two),
                const SizedBox(height: 16),
                _buildTextField(opt, 'Operator', 'Enter +, -, *, /', Icons.calculate, isOperator: true),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: calculator,
                  child: const Text('Calculate'),
                ),
                const SizedBox(height: 30),
                Center(
                  child: Text(
                    result == null
                        ? 'Enter values and operator to calculate'
                        : 'Result: ${result!.toStringAsFixed(2)}',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: result == null ? Colors.grey : Colors.deepPurple,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, String hint, IconData icon,
      {bool isOperator = false}) {
    return TextField(
      controller: controller,
      keyboardType: isOperator ? TextInputType.text : TextInputType.number,
      maxLength: isOperator ? 1 : null,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: Colors.deepPurple),
        counterText: '',
      ),
      textAlign: TextAlign.center,
      style: const TextStyle(fontSize: 18),
    );
  }
}
