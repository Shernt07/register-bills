import 'package:flutter/material.dart';

const Color customColor = Color(0x4811439F);

const List<Color> colorThemes = [
  customColor,
  Colors.black,
  Colors.white,
  Colors.red,
  Colors.pink,
  Colors.green,
];

class AppTheme {
  final int selectedColor;
  AppTheme({this.selectedColor = 0})
    : assert(
        selectedColor >= 0 && selectedColor <= colorThemes.length - 1,
        'colors must be betwen 0 and ${colorThemes.length}',
      );

  ThemeData theme() {
    return ThemeData(
      useMaterial3: true,
      colorSchemeSeed: colorThemes[selectedColor],
    );
  }
}


// class AppTheme {
//   static final ThemeData lightTheme = ThemeData(
//     colorScheme: ColorScheme.fromSeed(
//       seedColor: Colors.deepPurple,
//       brightness: Brightness.light,
//     ),
//     useMaterial3: true,
//   );

//   static final ThemeData darkTheme = ThemeData(
//     colorScheme: ColorScheme.fromSeed(
//       seedColor: Colors.deepPurple,
//       brightness: Brightness.dark,
//     ),
//     useMaterial3: true,
//   );
// }


//como se tenia en el main
// theme: ThemeData(
//         // El color de la aplicaciónm cambiarla a una archivo externo y averiguar como usar el modo oscuro.
//         colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
//       ),