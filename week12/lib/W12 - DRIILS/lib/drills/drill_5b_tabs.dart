// Problem: there are 2 tabs: Books and Profile. Add a Favourites tab
//          BETWEEN them: icon Icons.star, label 'Favourites'.
//          Its page shows 'My favourite books'.
//          Each tab must open its own page.
// Fix:
//
// Hint 1: you need 3 things: a new page widget (copy BooksTab), its place
//         in the IndexedStack, and its NavigationDestination.
// Hint 2: the bar only gives you a number: 0, 1 or 2. What must be the
//         same in the 2 lists?

import 'package:flutter/material.dart';

class LibraryTabsScreen extends StatefulWidget {
  const LibraryTabsScreen({super.key});

  @override
  State<LibraryTabsScreen> createState() => _LibraryTabsScreenState();
}

class _LibraryTabsScreenState extends State<LibraryTabsScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drill 5B: Tabs')),
      body: IndexedStack(
        index: currentIndex,
        children: const [BooksTab(), FavTab(), ProfileTab()],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        onDestinationSelected: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.book), label: 'Books'),
          NavigationDestination(icon: Icon(Icons.star), label: 'Favourites'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class BooksTab extends StatelessWidget {
  const BooksTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('All my books'));
  }
}

class FavTab extends StatelessWidget {
  const FavTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('My Favourite books'));
  }
}

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(child: Text('My profile'));
  }
}
