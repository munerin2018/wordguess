// =============================================================
// logic.dart
// 単語当てゲーム（ハングマン風）の計算部分（純粋なロジック）。
//   ・出題する単語のリスト
//   ・伏せ字の表示（当てた文字だけ見せる）
//   ・勝ち/負けの判定
// Flutter に依存しないので、test/logic_test.dart で検証できます。
// =============================================================

import 'dart:math';

class WordConfig {
  static const int maxMisses = 6; // 許されるミスの回数
}

// 出題する英単語（小文字）。ヒント付き。
const Map<String, String> wordHints = {
  'flutter': 'モバイルアプリのフレームワーク',
  'apple': '赤い果物',
  'banana': '黄色い果物',
  'computer': '計算する機械',
  'guitar': '弦楽器',
  'rocket': '宇宙へ飛ぶ乗り物',
  'island': '海に囲まれた陸地',
  'planet': '太陽のまわりを回る星',
  'animal': '生き物',
  'orange': 'オレンジ色の果物',
};

// 出題単語をランダムに選ぶ。
String pickWord(List<String> words, Random random) =>
    words[random.nextInt(words.length)];

// 表示用の伏せ字を作る。
// 当てた文字（guessed に含まれる）はそのまま、未当ては「_」にする。
// 例：word=apple, guessed={a,p} → "app__"
String maskedWord(String word, Set<String> guessed) {
  final buffer = StringBuffer();
  for (final ch in word.split('')) {
    buffer.write(guessed.contains(ch) ? ch : '_');
  }
  return buffer.toString();
}

// 単語をすべて当てたか（残りの「_」が無いか）。
bool isSolved(String word, Set<String> guessed) {
  return word.split('').every((ch) => guessed.contains(ch));
}

// その文字が単語に「含まれない」＝ミスかどうか。
bool isMiss(String word, String letter) => !word.contains(letter);
