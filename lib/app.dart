// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:m14_assignment_api_crud/CRUD/crud.dart';

ThemeData kLightTheme = ThemeData.light().copyWith(
  primaryColor: Colors.teal,
  primaryColorLight: Colors.teal.shade700,

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color.fromARGB(255, 255, 248, 248),
      foregroundColor: const Color.fromARGB(255, 134, 0, 151),
      shadowColor: Colors.purpleAccent,
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      side: const BorderSide(
        color: Color.fromARGB(85, 155, 39, 176),
        width: 0.5,
      ),
    ),
  ),
);

AppBar mmAppBarStyle(String pageTitle) {
  return AppBar(
    title: Text(pageTitle, style: const TextStyle(fontFamily: "Androgyne")),
    centerTitle: true,
    actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.settings))],
    elevation: 4,
    shadowColor: const Color.fromARGB(255, 80, 13, 92),
    backgroundColor: kLightTheme.primaryColor,
    foregroundColor: Colors.white,
    toolbarOpacity: 1,
    toolbarHeight: 60,
    shape: RoundedRectangleBorder(
      side: BorderSide(color: kLightTheme.primaryColorLight, width: 2),
    ),
    leadingWidth: 50,
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Basic Flutter App Testing",
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.light,

      theme: kLightTheme,
      // ThemeData(
      //   elevatedButtonTheme: ElevatedButtonThemeData(
      //     style: ElevatedButton.styleFrom(
      //       backgroundColor: const Color.fromARGB(255, 39, 176, 46),
      //       foregroundColor: Colors.white,
      //       shadowColor: Colors.purpleAccent,
      //       elevation: 5,
      //       shape: RoundedRectangleBorder(
      //         borderRadius: BorderRadius.circular(8),
      //       ),
      //       side: const BorderSide(color: Colors.purple, width: 2),
      //     ),
      //   ),
      // ),
      home: const Crud(),
      initialRoute: "crud",
      routes: {"crud": (context) => Crud()},
    );
  }
}
