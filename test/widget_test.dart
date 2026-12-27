import 'package:flutter_test/flutter_test.dart';
import 'package:hundred_fonts_offline/main.dart';

void main() {
  test('Unicode bold transformation changes Latin letters', () {
    expect(transformText('Hello 123', 0), '𝐇𝐞𝐥𝐥𝐨 𝟏𝟐𝟑');
  });

  test('unsupported characters remain readable', () {
    expect(transformText('Hello Hausa: ɓ Ɗ', 0), startsWith('𝐇𝐞𝐥𝐥𝐨'));
  });

  test('all 100 presets are available', () {
    expect(fontStyles.length, 100);
  });
}
