// ロジック（logic.dart）の自動テストです。

import 'package:flutter_test/flutter_test.dart';

import 'package:wordguess/game/logic.dart';

void main() {
  group('伏せ字', () {
    test('当てた文字だけ見える', () {
      expect(maskedWord('apple', {'a', 'p'}), 'app__');
    });
    test('何も当てていなければ全部伏せ字', () {
      expect(maskedWord('apple', {}), '_____');
    });
  });

  group('クリア判定', () {
    test('全文字当てれば solved', () {
      expect(isSolved('apple', {'a', 'p', 'l', 'e'}), isTrue);
    });
    test('一部欠けていれば未クリア', () {
      expect(isSolved('apple', {'a', 'p'}), isFalse);
    });
  });

  group('ミス判定', () {
    test('単語に無い文字はミス', () {
      expect(isMiss('apple', 'z'), isTrue);
    });
    test('単語にある文字はミスでない', () {
      expect(isMiss('apple', 'a'), isFalse);
    });
  });

  group('辞書', () {
    test('全単語にヒントがあり、小文字英字のみ', () {
      for (final entry in wordHints.entries) {
        expect(RegExp(r'^[a-z]+$').hasMatch(entry.key), isTrue);
        expect(entry.value.isNotEmpty, isTrue);
      }
    });
  });
}
