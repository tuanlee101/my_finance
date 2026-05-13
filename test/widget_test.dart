import 'package:flutter_test/flutter_test.dart';

import 'package:my_finance/main.dart';

void main() {
  testWidgets('Hiển thị màn hình Trang chủ', (WidgetTester tester) async {
    await tester.pumpWidget(const MyFinanceApp());

    expect(find.text('Trang chủ'), findsOneWidget);
    expect(find.text('Tổng tài sản'), findsOneWidget);
    expect(find.text('Giao dịch gần đây'), findsOneWidget);
  });
}
