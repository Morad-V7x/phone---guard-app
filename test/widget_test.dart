import 'package:flutter_test/flutter_test.dart';
import 'package:phone_guard/app.dart';

void main() {
  testWidgets('renders the Arabic dashboard and navigation', (tester) async {
    await tester.pumpWidget(const SentinelGuardApp());
    await tester.pumpAndSettle();

    expect(find.text('هاتفك تحت المراقبة'), findsOneWidget);
    expect(find.text('الحراسة مفعّلة'), findsOneWidget);
    expect(find.text('نظرة عامة'), findsOneWidget);
    expect(find.text('الإعدادات'), findsOneWidget);
  });
}
