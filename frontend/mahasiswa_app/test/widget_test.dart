import 'package:flutter_test/flutter_test.dart';
import 'package:mahasiswa_app/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MahasiswaApp(isLoggedIn: false));
    expect(find.byType(MahasiswaApp), findsOneWidget);
  });
}
