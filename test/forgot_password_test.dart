import 'package:finwise_app/ui/widgets/forgotPassword_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Next Step opens the new password form', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: ForgotpasswordForm())),
    );

    await tester.tap(find.text('Next Step'));
    await tester.pumpAndSettle();

    expect(find.text('New Password'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
