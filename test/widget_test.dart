import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:post_reader/main.dart';

void main() {
  testWidgets('Shows the title and a spinner while loading',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: PostListScreen()));

    expect(find.text('Post Reader'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
