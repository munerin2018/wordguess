// =============================================================
// game_screen.dart
// 単語当てゲーム本体（画面・入力・判定）。
//   ・隠れた英単語を、アルファベットのボタンで1文字ずつ予想
//   ・含まれない文字を選ぶとミス。6回ミスで負け
//   ・全部当てると勝ち。ヒントも表示
// 判定計算は logic.dart に分けています。
// =============================================================

import 'dart:math';

import 'package:flutter/material.dart';

import 'logic.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final Random _random = Random();

  late String _word; // お題の単語
  late String _hint; // ヒント
  final Set<String> _guessed = {}; // 予想した文字
  int _misses = 0; // ミス回数

  @override
  void initState() {
    super.initState();
    _newGame();
  }

  void _newGame() {
    final words = wordHints.keys.toList();
    _word = pickWord(words, _random);
    _hint = wordHints[_word]!;
    _guessed.clear();
    _misses = 0;
    setState(() {});
  }

  bool get _won => isSolved(_word, _guessed);
  bool get _lost => _misses >= WordConfig.maxMisses;
  bool get _finished => _won || _lost;

  // 文字を選んだとき
  void _guess(String letter) {
    if (_finished || _guessed.contains(letter)) return;
    setState(() {
      _guessed.add(letter);
      if (isMiss(_word, letter)) _misses++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('単語当てゲーム'),
        actions: [
          IconButton(
            onPressed: _newGame,
            icon: const Icon(Icons.refresh),
            tooltip: '新しい単語',
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text('ヒント：$_hint',
                style: const TextStyle(fontSize: 16, color: Colors.black54)),
            const SizedBox(height: 8),
            Text('ミス：$_misses / ${WordConfig.maxMisses}',
                style: TextStyle(
                    fontSize: 16,
                    color: _misses >= WordConfig.maxMisses - 1
                        ? Colors.red
                        : Colors.black87)),
            const SizedBox(height: 24),
            // 伏せ字（負け時は答えを見せる）
            Text(
              _lost ? _word.toUpperCase() : maskedWord(_word, _guessed).toUpperCase(),
              style: const TextStyle(
                  fontSize: 40, fontWeight: FontWeight.bold, letterSpacing: 8),
            ),
            const SizedBox(height: 24),
            if (_finished) _buildResult() else _buildKeyboard(),
          ],
        ),
      ),
    );
  }

  Widget _buildResult() {
    return Column(
      children: [
        Text(
          _won ? '🎉 正解！' : '💥 残念！ 答えは「$_word」',
          style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: _won ? Colors.green : Colors.red),
        ),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          onPressed: _newGame,
          icon: const Icon(Icons.replay),
          label: const Text('次の単語'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.amber,
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
          ),
        ),
      ],
    );
  }

  // a〜z のボタン
  Widget _buildKeyboard() {
    const letters = 'abcdefghijklmnopqrstuvwxyz';
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      alignment: WrapAlignment.center,
      children: letters.split('').map((ch) {
        final used = _guessed.contains(ch);
        final correct = used && _word.contains(ch);
        return SizedBox(
          width: 40,
          height: 44,
          child: ElevatedButton(
            onPressed: used ? null : () => _guess(ch),
            style: ElevatedButton.styleFrom(
              padding: EdgeInsets.zero,
              backgroundColor: used
                  ? (correct ? Colors.green : Colors.grey.shade400)
                  : Colors.indigo,
              foregroundColor: Colors.white,
              disabledBackgroundColor:
                  correct ? Colors.green : Colors.grey.shade400,
              disabledForegroundColor: Colors.white,
            ),
            child: Text(ch.toUpperCase(),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
        );
      }).toList(),
    );
  }
}
