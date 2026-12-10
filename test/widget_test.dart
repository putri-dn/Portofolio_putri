import 'package:flutter_test/flutter_test.dart';
import 'package:my_bio_app/main.dart';

void main() {
  testWidgets('Tombol apresiasi menambah hitungan', (tester) async {
    await tester.pumpWidget(const AplikasiPortofolio());
    expect(find.text('Putri Dwi Novianti'), findsOneWidget);
    final tombol = find.text('Beri Apresiasi (0)');
    await tester.ensureVisible(tombol);
    await tester.tap(tombol);
    await tester.pump();
    expect(find.text('Beri Apresiasi (1)'), findsOneWidget);
  });
}
