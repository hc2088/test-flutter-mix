import 'package:flutter_study/widget/provider_refresh_demo.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('点击 +1 后刷新计数', (tester) async {
    await tester.pumpWidget(const ProviderRefreshDemo());
    expect(find.text('计数：0'), findsOneWidget);

    await tester.tap(find.text('+1'));
    await tester.pump();
    expect(find.text('计数：1'), findsOneWidget);
  });
}
