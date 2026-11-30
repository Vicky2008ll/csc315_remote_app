import 'package:flutter_test/flutter_test.dart';
import 'package:csc315_remote_app/main.dart';

void main() {
  testWidgets('RemoteTodoApp builds without crashing', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const RemoteTodoApp());
    expect(find.byType(RemoteTodoApp), findsOneWidget);
  });
}
