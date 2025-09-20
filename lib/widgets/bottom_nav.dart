// main_screen.dart (formerly custom_bottom_nav_bar.dart)

import 'package:ctc_calc/pages/contact_us.dart';
import 'package:ctc_calc/pages/ctc_calculator_page.dart';
import 'package:ctc_calc/pages/tax_regime_page.dart';
import 'package:ctc_calc/provider/navigation_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  // Define the pages that the navigation will switch between.
  // This list is now static as it doesn't need to be rebuilt.
  static const List<Widget> _pages = <Widget>[
    CtcCalculatorPage(),
    TaxRegimePage(),
    AboutPage(), // Assuming contact_us.dart contains AboutPage
  ];

  @override
  Widget build(BuildContext context) {
    // Use context.watch for a more modern and concise syntax.
    final navProvider = context.watch<NavigationProvider>();

    return Scaffold(
      // 1. Use IndexedStack to preserve the state of each page.
      body: IndexedStack(
        index: navProvider.currentIndex,
        children: _pages,
      ),
      
      // 2. Replace the old BottomNavigationBar with the new NavigationBar.
      bottomNavigationBar: NavigationBar(
        selectedIndex: navProvider.currentIndex,
        onDestinationSelected: (index) => navProvider.updateIndex(index),
        
        // The indicator color is derived from the theme for a modern look.
        indicatorColor: Theme.of(context).colorScheme.primaryContainer,
        
        // 3. Define navigation destinations with distinct selected/unselected icons.
        destinations: const <NavigationDestination>[
          NavigationDestination(
            icon: Icon(Icons.calculate_outlined),
            selectedIcon: Icon(Icons.calculate_rounded),
            label: 'CTC',
          ),
          NavigationDestination(
            icon: Icon(Icons.balance_outlined),
            selectedIcon: Icon(Icons.balance_rounded),
            label: 'Tax Regime',
          ),
          NavigationDestination(
            icon: Icon(Icons.contact_mail_outlined),
            selectedIcon: Icon(Icons.contact_mail_rounded),
            label: 'Contact Us',
          ),
        ],
      ),
    );
  }
}