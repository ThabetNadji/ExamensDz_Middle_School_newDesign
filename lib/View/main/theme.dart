import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeData? _selectedTheme;
  //Typography defaultTypography;
  SharedPreferences? prefs;
  //ThemeData dark = ThemeData.dark().copyWith();
  ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.blue,
    scaffoldBackgroundColor: const Color(0xFFF2F2F7), // iOS System Background
    cardColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFF2F2F7),
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: Colors.black,
        fontSize: 17,
        fontWeight: FontWeight.w600,
        fontFamily: 'DroidArabicKufi',
      ),
      iconTheme: IconThemeData(color: Colors.blue),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    ),
    cardTheme: CardTheme(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
    ),
  );

  ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primarySwatch: Colors.blue,
    scaffoldBackgroundColor: AppColors.mainBackground, // iOS Secondary System Background
    cardColor: AppColors.navBarColorBase, // iOS Secondary System Fill
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.mainBackground,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 17,
        fontWeight: FontWeight.w600,
        fontFamily: 'DroidArabicKufi',
      ),
      iconTheme: IconThemeData(color: Colors.blueAccent),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
    ),
    cardTheme: CardTheme(
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: AppColors.navBarColorBase,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
    ),
  );

  ThemeProvider(bool darkThemeOn) {
    _selectedTheme = darkThemeOn ? darkTheme : lightTheme;
  }

  /*Future<void> swapTheme() async {
    prefs = await SharedPreferences.getInstance();

    if (_selectedTheme == darkTheme) {
      _selectedTheme = darkTheme;
      await prefs.setBool("darkTheme", true);
      //_selectedTheme = lightTheme;
      //await prefs.setBool("darkTheme", false);
    } else {
      //_selectedTheme = darkTheme;
      //await prefs.setBool("darkTheme", true);

      _selectedTheme = lightTheme;
      await prefs.setBool("darkTheme", false);
    }

    notifyListeners();
  }*/

  ThemeData getTheme() => _selectedTheme ?? lightTheme;
}
