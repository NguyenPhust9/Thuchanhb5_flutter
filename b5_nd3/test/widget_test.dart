import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:b1_nd3/models/post_model.dart';
import 'package:b1_nd3/widgets/post_tile.dart';


void main() {
  testWidgets('Hiển thị mô tả bài đăng', (tester) async {
    final post = Post(
      id: '1',
      imageUrl: 'https://example.com/img.png',
      description: 'Ảnh đẹp',
      userId: 'user1',
      createdAt: DateTime.now(),
    );
    await tester.pumpWidget(MaterialApp(home: PostTile(post: post)));
    expect(find.text('Ảnh đẹp'), findsOneWidget);
  });
}
