// 画面が表示されることを確認する簡単なテストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:wordguess/main.dart';

void main() {
  testWidgets('ヒントとキーボードが表示される', (WidgetTester tester) async {
    await tester.pumpWidget(const WordGuessApp());
    await tester.pump();

    expect(find.text('単語当てゲーム'), findsOneWidget);
    expect(find.textContaining('ヒント：'), findsOneWidget);
    expect(find.text('A'), findsOneWidget); // アルファベットボタン
  });
}
