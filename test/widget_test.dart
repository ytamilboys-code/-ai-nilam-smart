import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ai_nilam_smart/main.dart';

void main() {
  testWidgets('home screen shows app title and land tools', (tester) async {
    await tester.pumpWidget(const NilamApp());
    expect(find.text('AI Nilam Smart'), findsOneWidget);
    expect(find.text('நில அளவு கணிப்பான்'), findsOneWidget);
    expect(find.text('அலகு மாற்றி'), findsOneWidget);
  });

  testWidgets('home screen shows official sources and non-government disclaimer', (tester) async {
    await tester.pumpWidget(const NilamApp());
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -2200));
    await tester.pumpAndSettle();
    expect(find.textContaining('Official Government Sources & Disclaimer'), findsOneWidget);
    expect(find.text('https://eservices.tn.gov.in/'), findsOneWidget);
    expect(find.text('https://www.tnesevai.tn.gov.in/citizen/EsevaiServiceList.html'), findsOneWidget);
    expect(find.text('https://tnreginet.gov.in/'), findsOneWidget);
    expect(find.text('https://tngis.tn.gov.in/'), findsOneWidget);
    expect(find.textContaining('does not represent a government entity'), findsOneWidget);
  });
}
