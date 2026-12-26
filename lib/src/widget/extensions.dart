import 'package:flutter/widgets.dart';

extension ColorExtension on Color {
  Color copyWithoutAlpha(Color background) {
    if (a == 1.0) {
      return this;
    }
    return Color.from(
      alpha: 1.0,
      red: r * a + background.r * (1 - a),
      green: g * a + background.g * (1 - a),
      blue: b * a + background.b * (1 - a),
    );
  }
}
