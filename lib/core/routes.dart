import 'package:flutter/widgets.dart';
import 'package:flutter_application_1/screens/home_screen.dart';
import 'package:flutter_application_1/screens/surah_details_screen.dart';

class Routes {
  static const String initalRoute = HomeScreen.routeName;

  static final Map<String, Widget Function(BuildContext)> routes = {
    HomeScreen.routeName: (context) => HomeScreen(),

    SurahDetailsScreen.routeName: (context) {
      final int surahNumber = ModalRoute.of(context)!.settings.arguments as int;
      return SurahDetailsScreen(surahNumber: surahNumber);
    },
  };
}
