import 'package:flutter_test/flutter_test.dart';

import 'package:untitled3/main.dart';

void main() {
  testWidgets('Welcome screen shows primary actions', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('SIGN IN'), findsOneWidget);
    expect(find.text('SIGN UP'), findsOneWidget);
    expect(find.text('Calculator'), findsOneWidget);
  });
}
