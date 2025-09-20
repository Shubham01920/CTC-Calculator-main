import 'package:flutter/material.dart';
// Assuming these are your existing widget/data imports
import 'package:ctc_calc/widgets/banner_ad.dart';
import 'package:ctc_calc/widgets/tax_calculator.dart';
import 'package:ctc_calc/widgets/tax_data.dart';
import 'package:ctc_calc/widgets/tax_result_dispaly.dart';
import 'package:ctc_calc/widgets/tax_year_section.dart';

class TaxRegimePage extends StatefulWidget {
  const TaxRegimePage({super.key});

  @override
  State<TaxRegimePage> createState() => _TaxRegimePageState();
}

class _TaxRegimePageState extends State<TaxRegimePage> {
  // All existing state variables and logic are preserved
  final ScrollController _scrollController = ScrollController();
  Map<String, dynamic>? _taxResult2024;
  Map<String, dynamic>? _taxResult2025;
  bool _showResults = false;
  final GlobalKey _resultsKey = GlobalKey();

  // New state for animation
  bool _isContentVisible = false;

  @override
  void initState() {
    super.initState();
    // Trigger a fade-in animation shortly after the page loads
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        setState(() => _isContentVisible = true);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // Your existing _handleTaxCalculation method remains unchanged
  void _handleTaxCalculation(
    Map<String, dynamic> result2024,
    Map<String, dynamic> result2025,
  ) {
    setState(() {
      _taxResult2024 = result2024;
      _taxResult2025 = result2025;
      _showResults = true;
    });

    Future.delayed(const Duration(milliseconds: 100), () {
      if (_resultsKey.currentContext != null) {
        Scrollable.ensureVisible(
          _resultsKey.currentContext!,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // 1. Get theme data once for consistent styling
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      // Use a theme-appropriate background color
      backgroundColor: colorScheme.surfaceContainerLowest,
      // NOTE: Replace CustomAppBar with a standard M3 AppBar
      appBar: AppBar(
        title: const Text('Tax Regime Comparison'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Ad banner can sit outside the main scroll view
          const SafeArea(child: AdBanner()),
          Expanded(
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 500),
              opacity: _isContentVisible ? 1.0 : 0.0,
              child: ListView(
                controller: _scrollController,
                padding: const EdgeInsets.all(16.0),
                children: [
                  // --- Header Section ---
                  Text(
                    "New Tax Regime Changes",
                    style: textTheme.headlineSmall?.copyWith(color: colorScheme.primary),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Compare tax calculations under the new tax regime for FY 2024-25 vs FY 2025-26",
                    style: textTheme.bodyMedium?.copyWith(color: colorScheme.onSurfaceVariant),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),

                  // 2. Replace CustomContainer with Material 3 Card
                  Card(
                    elevation: 0,
                    color: colorScheme.surfaceContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: TaxCalculatorForm(onCalculate: _handleTaxCalculation),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // --- Conditional Results Display ---
                  if (_showResults && _taxResult2024 != null && _taxResult2025 != null)
                    Card.filled( // Use filled card for emphasis
                      key: _resultsKey,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: TaxResultDisplay(
                          result2024: _taxResult2024!,
                          result2025: _taxResult2025!,
                        ),
                      ),
                    ),
                  
                  // Use a divider with space for clean separation
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 24.0),
                    child: Divider(),
                  ),

                  // --- Informational Sections ---
                  // 3. Use Card.outlined for a clean, modern container style
                  Card.outlined(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: TaxYearSection(
                        year: "FY 2024-25",
                        taxSlabs: TaxData.taxSlabs2024,
                        features: TaxData.features2024,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card.outlined(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: TaxYearSection(
                        year: "FY 2025-26",
                        taxSlabs: TaxData.taxSlabs2025,
                        features: TaxData.features2025,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Card.outlined(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: _KeyChangesSection(), // 4. Extracted into a reusable widget
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- Helper Widget for Key Changes Section ---
class _KeyChangesSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Key Changes in FY 2025-26",
          style: textTheme.titleLarge?.copyWith(color: colorScheme.onSurface),
        ),
        const SizedBox(height: 16),
        for (final change in TaxData.keyChanges)
          _BulletedListItem(text: change), // 5. Use a dedicated list item widget
      ],
    );
  }
}

// --- Helper Widget for a single bullet point ---
class _BulletedListItem extends StatelessWidget {
  final String text;
  const _BulletedListItem({required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle_outline_rounded,
            size: 18,
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}