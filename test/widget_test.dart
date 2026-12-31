import 'package:flutter_test/flutter_test.dart';
import 'package:teraslaris_app/app.dart'; // sesuaikan dengan nama project

void main() {
  testWidgets('Splash pindah ke halaman Pilih Toko', (tester) async {
    await tester.pumpWidget(const TerasLarisApp());
    expect(find.text('TerasLaris'), findsOneWidget);

    // Tunggu timer splash selesai
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('Masuk sebagai toko mana?'), findsOneWidget);
    expect(find.text('Kedai Kopi Senja'), findsOneWidget);
  });
}