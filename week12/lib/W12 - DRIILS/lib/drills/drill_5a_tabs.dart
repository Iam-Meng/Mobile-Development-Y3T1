// Problem: tap the Settings tab: an error shows, not the Settings page.
//          The 3 tabs must work. SettingsTab is already written below.
// Fix:
//
// Hint: count the destinations in the bar, then count the pages in the
//       IndexedStack.

import 'package:flutter/material.dart';

class ThreeTabsScreen extends StatefulWidget {
  const ThreeTabsScreen({super.key});

  @override
  State<ThreeTabsScreen> createState() => _ThreeTabsScreenState();
}

class _ThreeTabsScreenState extends State<ThreeTabsScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drill 5A: Tabs')),
      body: IndexedStack(
        index: currentIndex,
        children: const [HomeTab(), StatsTab(), SettingsTab()],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Stats'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Home page'));
  }
}

class StatsTab extends StatelessWidget {
  const StatsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Stats page'));
  }
}

class SettingsTab extends StatelessWidget {
  const SettingsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('Settings page'));
  }
}
