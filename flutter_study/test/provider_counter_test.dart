import 'package:flutter/material.dart';
import 'package:flutter_study/widget/test_provider.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('点击一次按钮后，订阅同一个 Provider 的两个文本都更新', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Counter: 0'), findsOneWidget);
    expect(find.text('CounterDisplay Counter: 0'), findsOneWidget);

    await tester.tap(find.widgetWithText(ElevatedButton, 'Increment'));
    await tester.pump();

    expect(find.text('Counter: 1'), findsOneWidget);
    expect(find.text('CounterDisplay Counter: 1'), findsOneWidget);
  });
}
