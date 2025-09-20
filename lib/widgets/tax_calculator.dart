import 'package:ctc_calc/widgets/tax_calculator_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TaxCalculatorForm extends StatefulWidget {
  final Function(Map<String, dynamic>, Map<String, dynamic>) onCalculate;

  const TaxCalculatorForm({super.key, required this.onCalculate});

  @override
  State<TaxCalculatorForm> createState() => _TaxCalculatorFormState();
}

class _TaxCalculatorFormState extends State<TaxCalculatorForm> {
  final _incomeController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isCalculating = false;

  @override
  void dispose() {
    _incomeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Get theme data once for consistent styling throughout the widget.
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // --- Header ---
          Text(
            "Tax Calculator",
            style: textTheme.titleLarge,
          ),
          const SizedBox(height: 24),

          // --- Input Field ---
          // 1. Simplified TextFormField using Material 3's built-in decoration styles.
          TextFormField(
            controller: _incomeController,
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(10),
            ],
            decoration: InputDecoration(
              labelText: "Annual Income",
              prefixText: "₹ ",
              border: const OutlineInputBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
            ),
            style: textTheme.bodyLarge,
            validator: _validateIncome,
          ),
          const SizedBox(height: 24),

          // --- Calculate Button ---
          // 2. Standardized ElevatedButton that inherits its style from the theme.
          ElevatedButton(
            // The disabled state is handled automatically by providing `null` to onPressed.
            onPressed: _isCalculating ? null : _handleCalculate,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 16),
              textStyle: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            // 3. Cleaner loading indicator implementation.
            child: _isCalculating
                ? const _CalculatingIndicator()
                : const Text("Calculate Tax", style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold),),
          ),
        ],
      ),
    );
  }

  // Your existing validation logic is preserved.
  String? _validateIncome(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your annual income';
    }
    double? income = double.tryParse(value);
    if (income == null) {
      return 'Please enter a valid number';
    }
    if (income <= 0) {
      return 'Income must be greater than 0';
    }
    if (income > 999999999) { // Increased limit slightly
      return 'Income seems too high';
    }
    return null;
  }

  // Your existing calculation handler is preserved, with a themed SnackBar.
  void _handleCalculate() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isCalculating = true);

    try {
      double income = double.parse(_incomeController.text);

      // Using compute for heavy calculations can prevent UI jank.
      // (This is an optional but recommended pattern for complex logic).
      final results = await Future.wait([
        Future(() => TaxCalculationService.calculateTax2024(income)),
        Future(() => TaxCalculationService.calculateTax2025(income)),
      ]);
      
      // Simulate network/calculation delay if needed
      await Future.delayed(const Duration(milliseconds: 300));
      
      widget.onCalculate(results[0], results[1]);

    } catch (e) {
      // 4. SnackBar now uses theme colors for consistency.
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error calculating tax: $e'),
            backgroundColor: Theme.of(context).colorScheme.error,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isCalculating = false);
      }
    }
  }
}

// --- Helper widget for the button's loading state ---
class _CalculatingIndicator extends StatelessWidget {
  const _CalculatingIndicator();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            color: Theme.of(context).colorScheme.onPrimary,
          ),
        ),
        const SizedBox(width: 12),
        const Text("Calculating..."),
      ],
    );
  }
}