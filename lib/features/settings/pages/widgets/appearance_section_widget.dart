import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/theme_viewmodel.dart';
import 'color_picker_item.dart';

class ColorPickerBottomSheet extends ConsumerWidget {
  final WidgetRef ref;

  const ColorPickerBottomSheet({super.key, required this.ref});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Select Theme Color',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 16,
            children: AppPalette.availablePrimaryColors.map((color) {
              return ColorPickerItem(
                color: color,
                onTap: () {
                  ref.read(themeViewModelProvider.notifier).changeColor(color);
                  context.pop();
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
