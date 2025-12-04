import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:b1_nd1/main.dart';

void main() {
  testWidgets('App starts and shows main screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const RecipeApp());

    // Kiểm tra AppBar hiển thị tiêu đề
    expect(find.text('Công thức Nấu ăn'), findsOneWidget);

    // Kiểm tra ít nhất một công thức hiển thị
    // Vì chúng ta có danh sách 'recipes' trong main.dart
    expect(find.byType(ListTile), findsWidgets);
  });

  testWidgets('Tap a recipe opens detail screen', (WidgetTester tester) async {
    await tester.pumpWidget(const RecipeApp());

    // Bấm vào công thức đầu tiên
    await tester.tap(find.byType(ListTile).first);
    await tester.pumpAndSettle(); // Đợi animation chuyển màn hình

    // Kiểm tra màn hình chi tiết hiển thị tên công thức đầu tiên
    expect(find.text('Spaghetti Bolognese'), findsOneWidget);

    // Kiểm tra nguyên liệu hiển thị
    expect(find.text('Nguyên liệu'), findsOneWidget);
    expect(find.textContaining('• 200g spaghetti'), findsOneWidget);

    // Kiểm tra các bước hiển thị
    expect(find.text('Các bước thực hiện'), findsOneWidget);
    expect(find.textContaining('1. Luộc spaghetti theo hướng dẫn trên bao bì.'), findsOneWidget);
  });
}
