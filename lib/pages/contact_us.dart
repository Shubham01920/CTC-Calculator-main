// about_page.dart - REFACTORED

import 'package:flutter/material.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  bool _isContentVisible = false;

  @override
  void initState() {
    super.initState();
    // Trigger the animation shortly after the page loads
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) {
        setState(() {
          _isContentVisible = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      // Make the AppBar background transparent to blend with the body
      backgroundColor: colorScheme.surfaceContainerLowest,
      appBar: AppBar(
        title: const Text('Contact Us'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: AnimatedOpacity(
        duration: const Duration(milliseconds: 500),
        opacity: _isContentVisible ? 1.0 : 0.0,
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          children: [
            const SizedBox(height: 20),
            _buildSectionHeader(
              context,
              icon: Icons.email_outlined,
              title: 'Get in Touch',
            ),
            const SizedBox(height: 8),
            Text(
              "We'd love to hear from you! If you have any questions, feedback, or concerns, please don't hesitate to reach out.",
              style: textTheme.bodyLarge,
            ),
            const SizedBox(height: 24),
            Card.outlined(
              child: ListTile(
                leading: Icon(Icons.mail_outline, color: colorScheme.primary),
                title: Text(
                  'purplemerit@gmail.com',
                  style: textTheme.titleSmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                onTap: () {},
              ),
            ),
            const SizedBox(height: 32),
            Card(
              // Using a slightly different tone from the theme for visual separation
              color: colorScheme.surfaceContainer,
              elevation: 0,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionHeader(
                      context,
                      icon: Icons.bug_report_outlined,
                      title: 'Report Technical Issues',
                    ),
                    const SizedBox(height: 12),
                    Text(
                      "When reporting issues, please include:",
                      style: textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 12),
                    const _BulletedList(items: [
                      'Browser type and version',
                      'Device type',
                      'A clear description of the issue',
                      'Screenshots (if possible)',
                    ]),
                    const SizedBox(height: 16),
                    Text(
                      'Note: For urgent matters, please include "URGENT" in your email subject line.',
                      style: textTheme.bodySmall?.copyWith(fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              ),
            ),
             const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // Helper widget for section headers to reduce code duplication
  Widget _buildSectionHeader(BuildContext context, {required IconData icon, required String title}) {
    return Row(
      children: [
        Icon(icon, color: Theme.of(context).colorScheme.primary),
        const SizedBox(width: 12),
        Text(title, style: Theme.of(context).textTheme.titleLarge),
      ],
    );
  }
}

// Helper widget for the bulleted list
class _BulletedList extends StatelessWidget {
  final List<String> items;
  const _BulletedList({required this.items});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: items.map((item) => Padding(
        padding: const EdgeInsets.only(bottom: 6.0),
        child: Text(
          '•  $item',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      )).toList(),
    );
  }
}