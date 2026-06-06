import 'package:dynamic_offline_app/features/home/pages/favorites_page.dart';
import 'package:dynamic_offline_app/features/settings/pages/settings_page.dart';
import 'package:flutter/material.dart';

import 'widgets/bottom_navigation.dart';
import 'home_page.dart';

ValueNotifier<int> indexChangeNotifier = ValueNotifier(0);

class MainPage extends StatelessWidget {
  MainPage({super.key});

  final _pages = [const HomePage(), FavoritesPage(), const SettingsPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const BottomNavigationWidget(),
      body: SafeArea(
        child: ValueListenableBuilder(
          valueListenable: indexChangeNotifier,
          builder: (BuildContext context, int index, Widget? _) {
            return _pages[index];
          },
        ),
      ),
    );
  }
}
