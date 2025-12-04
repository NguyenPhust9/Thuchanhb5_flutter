import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:b1_nd2/main.dart';

void main() {
  testWidgets('WeatherApp builds without crashing', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const WeatherApp());

    // Kiểm tra xem AppBar có tiêu đề "Weather App" không
    expect(find.text('Weather App'), findsOneWidget);

    // Kiểm tra TextField và nút ElevatedButton có tồn tại
    expect(find.byType(TextField), findsOneWidget);
    expect(find.byType(ElevatedButton), findsOneWidget);
  });
}
