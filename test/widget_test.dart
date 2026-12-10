import 'package:flutter_test/flutter_test.dart';
import 'package:aplikasi_hr/main.dart';

void main() {
  testWidgets('Aplikasi HR berhasil ditampilkan', (WidgetTester tester) async {
    await tester.pumpWidget(const AplikasiHR());

    expect(find.text('Aplikasi HR — BAB 6'), findsOneWidget);
  });
}
