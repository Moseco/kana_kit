import 'package:checks/checks.dart';
import 'package:kana_kit/kana_kit.dart';
import 'package:test/test.dart';

/// Checks that every node in the [tree] can be reached and converted.
void checkMapping(Map<String, dynamic> tree, {String path = ''}) {
  for (final MapEntry(:key, :value) in tree.entries) {
    if (key.isEmpty) {
      check(value, because: 'value of "$path"')
          .isA<String>()
          .not((it) => it.contains('\u{fffd}'));
      continue;
    }

    // Mappings are walked one character at a time.
    check(key, because: 'key "$key" in "$path"').length.equals(1);
    check(value, because: 'node "$path$key"').isA<Map<String, dynamic>>();
    checkMapping(value as Map<String, dynamic>, path: '$path$key');
  }
}

void main() {
  group('Romanization', () {
    test('supports value equality', () {
      check(Romanization.hepburn).equals(Romanization.hepburn);
    });

    test('.toString is correct', () {
      check(Romanization.hepburn.toString()).equals('Romanization(Hepburn)');
    });

    group('has a valid mapping for', () {
      for (final romanization in Romanization.values) {
        test('${romanization.name} kana to romaji', () {
          checkMapping(romanization.kanaToRomajiMap);
        });

        test('${romanization.name} romaji to kana', () {
          checkMapping(romanization.romajiToKanaMap);
        });
      }
    });
  });
}
