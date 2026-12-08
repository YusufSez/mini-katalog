import 'package:flutter_test/flutter_test.dart';
import 'package:mini_katalog/main.dart';

void main() {
  testWidgets('Ana sayfa başlığı görünür', (tester) async {
    await tester.pumpWidget(const MiniKatalogApp());
    await tester.pump();

    expect(find.text('Mini Katalog'), findsOneWidget);
  });
}
