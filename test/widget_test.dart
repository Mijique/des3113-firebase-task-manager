import 'package:flutter_test/flutter_test.dart';

import 'package:my_task_manager/main.dart';

void main() {
  testWidgets('app shows the login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyTaskManagerApp());

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Sign in to manage your tasks'), findsOneWidget);
  });
}
