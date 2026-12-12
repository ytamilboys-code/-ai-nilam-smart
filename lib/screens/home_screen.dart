import 'package:flutter/material.dart';

import '../ads/ad_manager.dart';
import '../ads/banner_ad_widget.dart';
import '../widgets/official_sources_disclaimer.dart';
import 'about_screen.dart';
import 'land_calculator_screen.dart';
import 'unit_converter_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    AdManager.preload();
  }

  Future<void> _openTool(Widget page) async {
    await AdManager.showInterstitial();
    if (!mounted) return;
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  Future<void> _watchRewardedAd() async {
    final rewarded = await AdManager.showRewarded();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          rewarded
              ? 'விளம்பரம் பார்த்ததற்கு நன்றி!'
              : 'விளம்பரம் இப்போது கிடைக்கவில்லை. பிறகு முயற்சிக்கவும்.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = <({String ta, String en, IconData icon, Widget page})>[
      (ta: 'நில அளவு கணிப்பான்', en: 'Land Calculator', icon: Icons.square_foot, page: const LandCalculatorScreen()),
      (ta: 'அலகு மாற்றி', en: 'Unit Converter', icon: Icons.swap_horiz, page: const UnitConverterScreen()),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Nilam Smart'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'About / Settings',
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen()));
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('உங்கள் நிலத்திற்கு ஸ்மார்ட் உதவியாளர்',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('Land tools for Tamil Nadu and India'),
          const SizedBox(height: 18),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.15),
            itemBuilder: (context, i) {
              final item = items[i];
              return Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () => _openTool(item.page),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Icon(item.icon, size: 38, color: Theme.of(context).colorScheme.primary),
                      const SizedBox(height: 10),
                      Text(item.ta, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w700)),
                      Text(item.en, textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodySmall),
                    ]),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: const Icon(Icons.card_giftcard),
              title: const Text('விளம்பரம் பார்த்து ஆதரவு'),
              subtitle: const Text('Watch a rewarded ad to support the app'),
              onTap: _watchRewardedAd,
            ),
          ),
          const SizedBox(height: 20),
          const OfficialSourcesDisclaimer(),
          const SizedBox(height: 12),
        ],
      ),
      bottomNavigationBar: const SafeArea(child: BannerAdWidget()),
    );
  }
}
