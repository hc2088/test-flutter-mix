import 'package:flutter/material.dart';
import 'package:flutter_study/widget/theme_refresh_demo.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('切换主题后同一个 HomePage Element 显示新颜色', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ThemeRefreshDemo()));
    final home = find.byType(HomePage);
    final element = tester.element(home);
    Color? helloColor() => tester.widget<Text>(find.text('Hello')).style?.color;

    expect(helloColor(), Colors.blue);
    await tester.tap(find.text('切换主题色'));
    await tester.pump();
    expect(tester.element(home), same(element));
    expect(helloColor(), Colors.orange);
  });
}
