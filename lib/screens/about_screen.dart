import 'package:flutter/material.dart';
import '../widgets/official_sources_disclaimer.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About / Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'AI Nilam Smart',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  const Text('Tamil Nadu land information & calculator utility'),
                  const SizedBox(height: 4),
                  const Text('Version: 1.0.1 (2)'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const OfficialSourcesDisclaimer(),
        ],
      ),
    );
  }
}
