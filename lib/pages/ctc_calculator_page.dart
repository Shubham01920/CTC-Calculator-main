import 'package:flutter/material.dart';
import '../widgets/ctc_calculator_form.dart'; // This widget is unchanged

class CtcCalculatorPage extends StatelessWidget {
  const CtcCalculatorPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the dynamic color scheme from the theme
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      // Use a subtle background from the theme for a modern look
      backgroundColor: colorScheme.surfaceContainerLowest,
      
      appBar: AppBar(
        // The title remains the same
        title: const Text('CTC Calculator'),
        
        // Remove hardcoded colors to allow the theme to apply wallpaper colors
        backgroundColor: Colors.transparent,
        
        // Setting elevation to 0 helps blend the AppBar with the body
        elevation: 0,
      ),
      
      // Your form widget will now be placed on a properly themed background
      body: const CtcCalculatorForm(),
      
    );
  }
}