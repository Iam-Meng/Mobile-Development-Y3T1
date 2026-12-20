import 'package:flutter/material.dart';

import 'drills/drill_1b_form.dart';
import 'drills/drill_2b_controller.dart';
import 'drills/drill_3b_integer.dart';
import 'drills/drill_4b_checkbox.dart';
import 'drills/drill_5a_tabs.dart';
import 'drills/drill_5b_tabs.dart';
import 'drills/drill_6b_push_pop.dart';
import 'drills/drill_7a_back_home.dart';
import 'drills/drill_7b_choose_screen.dart';

// Which drill? Write the start of its file name, save, then press R
// in the terminal. A drill whose problem says "red line" doesn't run:
// just fix the red line.
const String run = 'drill_6b';

const Map<String, Widget> screens = {
  'drill_1b': ContactFormScreen(),
  'drill_2b': AddBookScreen(),
  'drill_3b': PagesReadScreen(),
  'drill_4b': SignUpScreen(),
  'drill_5a': ThreeTabsScreen(),
  'drill_5b': LibraryTabsScreen(),
  'drill_6b': BookListScreen(),
  'drill_7a': ShopHomeScreen(),
  'drill_7b': ExamHomeScreen(),
};

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: screens[run] ??
          const Scaffold(body: Center(child: Text('No drill with this name'))),
    ),
  );
}
