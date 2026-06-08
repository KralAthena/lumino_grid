import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:lumino_grid/main.dart';

void main() {
  testWidgets('App starts with main menu', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: NeonFlowApp()));

    expect(find.text('NEONFLOW'), findsOneWidget);
    expect(find.text('CYBER PUZZLE'), findsOneWidget);
  });
}
