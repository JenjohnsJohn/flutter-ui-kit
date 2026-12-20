import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_ui_kit/main.dart';

void main() {
  testWidgets('action delegates to the host', (tester) async {
    var taps = 0;
    await tester.pumpWidget(MaterialApp(home: Scaffold(body: EmptyPanel(
      message: 'Offline', label: 'Retry', onRetry: () => taps++,
    ))));
    await tester.tap(find.text('Retry'));
    expect(taps, 1);
  });
}
