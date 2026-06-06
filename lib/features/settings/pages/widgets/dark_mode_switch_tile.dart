import 'package:flutter/material.dart';

class DarkModeSwitchTile extends StatelessWidget {
  final bool value;
  final Function(bool) onChanged;

  const DarkModeSwitchTile({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return SwitchListTile(
      secondary: Icon(Icons.dark_mode_outlined, color: colorScheme.primary),
      title: const Text('Dark Mode'),
      value: value,
      onChanged: onChanged,
      activeThumbColor: colorScheme.primary,
    );
  }
}
