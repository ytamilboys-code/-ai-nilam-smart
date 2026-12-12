import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class OfficialSourcesDisclaimer extends StatelessWidget {
  const OfficialSourcesDisclaimer({super.key, this.compact = false});

  final bool compact;

  static const _sources = <({String ta, String en, String url})>[
    (
      ta: 'தமிழ்நாடு இ-சேவைகள் (அதிகாரப்பூர்வ நிலப் பதிவுகள்)',
      en: 'Tamil Nadu e-Services (official land-record portal)',
      url: 'https://eservices.tn.gov.in/',
    ),
    (
      ta: 'தமிழ்நாடு இ-சேவை (நிலச் சேவை பட்டியல்)',
      en: 'Tamil Nadu e-Sevai (land-service list)',
      url: 'https://www.tnesevai.tn.gov.in/citizen/EsevaiServiceList.html',
    ),
    (
      ta: 'தமிழ்நாடு பதிவுத்துறை (வழிகாட்டி மதிப்பு & EC)',
      en: 'Tamil Nadu Registration Department (Guideline Value & EC)',
      url: 'https://tnreginet.gov.in/',
    ),
    (
      ta: 'தமிழ்நாடு நில அளவை மற்றும் தீர்வுத்துறை',
      en: 'Tamil Nadu Land Survey and Settlement Department',
      url: 'https://tngis.tn.gov.in/',
    ),
  ];

  static const String disclaimerEn =
      'Disclaimer: AI Nilam Smart is an independent utility app and does not represent a government entity, nor is it affiliated with the Government of Tamil Nadu or the Government of India. Calculations and unit conversions are provided for informational and estimation purposes only and do not constitute official government records or legal proof of ownership.';

  static const String disclaimerTa =
      'பொறுப்புத் துறப்பு: AI Nilam Smart ஒரு சுயாதீனமான பயன்பாட்டுச் செயலியாகும். இது எந்த அரசு நிறுவனத்தையும் பிரதிநிதித்துவப்படுத்தவில்லை; தமிழ்நாடு அரசு அல்லது இந்திய அரசுடன் தொடர்புடையதும் அல்ல. இதில் உள்ள கணக்கீடுகள் மற்றும் அலகு மாற்றங்கள் தகவல் மற்றும் மதிப்பீட்டு நோக்கங்களுக்காக மட்டுமே வழங்கப்படுகின்றன; இவை அதிகாரப்பூர்வ அரசு ஆவணங்களோ அல்லது உரிமைக்கான சட்டப்பூர்வ ஆதாரமோ ஆகாது.';

  Future<void> _openLink(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('இணைப்பை திறக்க முடியவில்லை / Could not open link: $url')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.verified_user_outlined, color: theme.colorScheme.primary),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'அதிகாரப்பூர்வ அரசு ஆதாரங்கள் & பொறுப்புத் துறப்பு\nOfficial Government Sources & Disclaimer',
                    style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ..._sources.map((s) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: InkWell(
                    onTap: () => _openLink(context, s.url),
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 2),
                            child: Icon(Icons.open_in_new, size: 18),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(s.ta, style: const TextStyle(fontWeight: FontWeight.w600)),
                                Text(s.en, style: theme.textTheme.bodySmall),
                                Text(
                                  s.url,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: theme.colorScheme.primary,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )),
            const Divider(height: 16),
            Text(
              disclaimerTa,
              style: const TextStyle(fontSize: 12, height: 1.4),
            ),
            const SizedBox(height: 8),
            Text(
              disclaimerEn,
              style: const TextStyle(fontSize: 12, height: 1.4, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}
