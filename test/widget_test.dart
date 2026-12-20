
import 'package:flutter_test/flutter_test.dart';
import 'package:kelana_rasa/main.dart';

void main() {
  testWidgets('Kelana Rasa berhasil dibuka', (tester) async {
    await tester.pumpWidget(const KelanaRasaApp());

    expect(find.text('Kelana Rasa'), findsOneWidget);
    expect(find.text('Ruang Koleksimu ✿'), findsOneWidget);
  });
}
