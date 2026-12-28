import 'package:flutter_test/flutter_test.dart';
import 'package:hundred_fonts_offline/main.dart';

void main() {
  test('bold Unicode transformation works', () {
    expect(transformText('Hello 123', 0), '𝐇𝐞𝐥𝐥𝐨 𝟏𝟐𝟑');
  });

  test('unsupported characters remain readable', () {
    expect(transformText('Hello Hausa: ɓ Ɗ', 0), startsWith('𝐇𝐞𝐥𝐥𝐨'));
  });

  test('the catalog contains 100 uniquely named styles', () {
    expect(fontStyles.length, 100);
    expect(fontStyles.map((style) => style.name).toSet().length, 100);
  });

  test('all 100 styles produce distinct copyable output', () {
    final outputs = List.generate(
      100,
      (index) => transformText('Unique Font 123', index),
    );
    expect(outputs.toSet().length, 100);
  });

  test('style indices do not repeat the same transformation every 16 items', () {
    expect(transformText('Sample Text', 0), isNot(transformText('Sample Text', 16)));
    expect(transformText('Sample Text', 0), isNot(transformText('Sample Text', 99)));
  });
}
