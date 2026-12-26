import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:multigauge/src/widget/extensions.dart';

void main() {
  const background = Color(0xFF6496C8);

  test('returns an opaque color unchanged', () {
    const color = Color(0xFF102030);
    expect(color.copyWithoutAlpha(background), color);
  });

  test('blends a translucent color with the background', () {
    expect(
      const Color(0x33FF0000).copyWithoutAlpha(background).toARGB32(),
      0xFF8378A0,
    );
  });

  test('replaces a transparent color with the background', () {
    expect(const Color(0x00000000).copyWithoutAlpha(background), background);
  });
}
