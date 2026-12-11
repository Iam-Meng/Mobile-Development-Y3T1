import 'package:flutter/material.dart';

import 'drills/drill_2b_set_state.dart';
import 'drills/drill_3b_getter.dart';
import 'drills/drill_4b_conditions.dart';
import 'drills/drill_5b_enum.dart';
import 'drills/drill_6b_callback.dart';
import 'drills/drill_7a_list_view.dart';
import 'drills/drill_8a_text_field.dart';
import 'drills/drill_8b_text_field.dart';
import 'drills/drill_9a_form.dart';
import 'drills/drill_9b_form.dart';

// Which drill? Write the start of its file name, save, then press R
// in the terminal. A drill whose problem says "red line" doesn't run:
// just fix the red line.
const String run = 'drill_9b';

const Map<String, Widget> screens = {
  'drill_2b': FavouriteScreen(),
  'drill_3b': TitleStatusScreen(),
  'drill_4b': ClearAllScreen(),
  'drill_5b': MoodListScreen(),
  'drill_6b': RatingScreen(),
  'drill_7a': LongListScreen(),
  'drill_8a': TitleFieldScreen(),
  'drill_8b': QuickAddScreen(),
  'drill_9a': BookFormScreen(),
  'drill_9b': NumbersFormScreen(),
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
