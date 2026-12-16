import 'package:flutter_test/flutter_test.dart';
import 'package:module13_assignment/main.dart';

void main() {
  testWidgets('TaskApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const TaskApp());
  });
}
