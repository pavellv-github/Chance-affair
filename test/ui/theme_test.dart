import 'package:chance_affair/ui/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('theme uses the shared palette and control height', () {
    final theme = buildTheme();
    expect(theme.colorScheme.primary, AppColors.orange);
    expect(theme.scaffoldBackgroundColor, AppColors.ink);
    final filled = theme.filledButtonTheme.style!.minimumSize!.resolve({});
    final outlined = theme.outlinedButtonTheme.style!.minimumSize!.resolve({});
    expect(filled?.height, AppControlSize.buttonHeight);
    expect(outlined, filled);
  });

  test('focus does not change the input corner radius', () {
    final input = buildTheme().inputDecorationTheme;
    final border = input.border! as OutlineInputBorder;
    final focused = input.focusedBorder! as OutlineInputBorder;
    expect(border.borderRadius, BorderRadius.circular(AppRadii.control));
    expect(focused.borderRadius, border.borderRadius);
    expect(focused.borderSide.color, AppColors.orange);
  });
}
