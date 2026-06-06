import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/theme_viewmodel.dart';

import 'widgets/appearance_section_widget.dart';
import 'widgets/dark_mode_switch_tile.dart';
import 'widgets/font_picker_bottom_sheet.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeState = ref.watch(themeViewModelProvider);
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    "Appearance",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.primary,
                    ),
                  ),
                ),
                DarkModeSwitchTile(
                  value: themeState.themeMode == ThemeMode.dark,
                  onChanged: (value) {
                    ref
                        .read(themeViewModelProvider.notifier)
                        .toggleDarkMode(value);
                  },
                ),
                ListTile(
                  leading: Icon(
                    Icons.color_lens_outlined,
                    color: colorScheme.primary,
                  ),
                  title: const Text('Theme Color'),
                  subtitle: const Text('Customize app theme'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => showModalBottomSheet(
                    context: context,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),
                    builder: (context) {
                      return ColorPickerBottomSheet(ref: ref);
                    },
                  ),
                ),
                ListTile(
                  leading: Icon(Icons.text_fields, color: colorScheme.primary),
                  title: const Text('Font Size'),
                  subtitle: const Text('Adjust text size'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(20),
                        ),
                      ),
                      builder: (_) => const FontPickerBottomSheet(),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
