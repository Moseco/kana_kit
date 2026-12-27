part of '../kana_kit.dart';

bool _isCharInRange(
  String char, {
  required int start,
  required int end,
}) {
  assert(
    char.length == 1,
    'char must be a single character',
  );

  final code = char.code;
  return start <= code && code <= end;
}

bool _isCharHiragana(String char) {
  assert(
    char.length == 1,
    'char must be a single character',
  );

  return _isCharLongDash(char) ||
      _isCharInRange(
        char,
        start: hiraganaStart,
        end: hiraganaEnd,
      );
}

bool _isCharKatakana(String char) {
  assert(
    char.length == 1,
    'char must be a single character',
  );

  return _isCharInRange(
    char,
    start: katakanaStart,
    end: katakanaEnd,
  );
}

/// Takes a rune instead of a character, since rare kanji such as '𠮟' consist
/// of two code units.
bool _isRuneKanji(int rune) {
  return kanjiRanges.any((range) => range.$1 <= rune && rune <= range.$2);
}

bool _isCharUpperCase(String char) {
  assert(
    char.length == 1,
    'char must be a single character',
  );

  return _isCharInRange(
    char,
    start: latinUppercaseStart,
    end: latinUppercaseEnd,
  );
}

bool _isCharKana(String char) {
  assert(
    char.length == 1,
    'char must be a single character',
  );

  return _isCharHiragana(char) || _isCharKatakana(char);
}

bool _isCharLongDash(String char) {
  assert(
    char.length == 1,
    'char must be a single character',
  );

  return char.code == prolongedSoundMark;
}

bool _isCharSlashDot(String char) {
  assert(
    char.length == 1,
    'char must be a single character',
  );

  return char.code == kanaSlashDot;
}

bool _isCharRomaji(String char) {
  assert(
    char.length == 1,
    'char must be a single character',
  );

  return romajiRanges.any((range) {
    return _isCharInRange(char, start: range.$1, end: range.$2);
  });
}

bool _isCharEnglishPunctuation(String char) {
  assert(
    char.length == 1,
    'char must be a single character',
  );

  return enPunctuationRanges.any((range) {
    return _isCharInRange(char, start: range.$1, end: range.$2);
  });
}

/// Takes a rune instead of a character, since rare kanji such as '𠮟' consist
/// of two code units.
bool _isRuneJapanese(int rune) {
  return japaneseRanges.any((range) => range.$1 <= rune && rune <= range.$2);
}
