import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static Color primary = Color.fromRGBO(57, 165, 82, 1);
  static Color darkPrimary = Color.fromARGB(20, 26, 46, 1);
  static Color blackColor = Colors.black;
  static Color whiteColor = Colors.white;

  static ThemeData lightTheme = ThemeData(
      useMaterial3: false,
      appBarTheme: AppBarTheme(
        shape:  RoundedRectangleBorder(borderRadius: BorderRadius.only(bottomRight: Radius.circular(20),bottomLeft: Radius.circular(20))),
        iconTheme: IconThemeData(color: whiteColor, size: 30),
        color: primary,
        elevation: 0,
        centerTitle: true,
      ),
     // scaffoldBackgroundColor: Colors.transparent,
      textTheme: TextTheme(
        bodySmall: (GoogleFonts.elMessiri(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Colors.black,
        )),
        bodyMedium: (GoogleFonts.elMessiri(
          fontSize: 22,
          fontWeight: FontWeight.w400,
          color: Colors.black,
        )),
        bodyLarge: (GoogleFonts.elMessiri(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: Colors.black,
        )),
        displayMedium: (GoogleFonts.elMessiri(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Colors.black,
        )),
        displaySmall: (GoogleFonts.elMessiri(
          fontSize: 10,
          fontWeight: FontWeight.w400,
          color: Color.fromARGB(121, 130, 139, 1),
        )),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        type: BottomNavigationBarType.shifting,
        selectedItemColor: blackColor,
        unselectedItemColor: whiteColor,
        backgroundColor: primary,
        // selectedItemColor: Colors.amber,
        // unselectedItemColor:  Colors.black
      ),
      bottomSheetTheme: BottomSheetThemeData(
          backgroundColor: whiteColor
      ));

  static ThemeData darkTheme = ThemeData(
      useMaterial3: false,

      appBarTheme: AppBarTheme(
        iconTheme: IconThemeData(color: whiteColor, size: 20),
        color: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      scaffoldBackgroundColor: Colors.transparent,
      textTheme: TextTheme(
        bodySmall: (GoogleFonts.elMessiri(
          fontSize: 20,
          fontWeight: FontWeight.w400,
          color: whiteColor,
        )),
        bodyMedium: (GoogleFonts.elMessiri(
          fontSize: 25,
          fontWeight: FontWeight.w500,
          color: whiteColor,
        )),
        bodyLarge: (GoogleFonts.elMessiri(
          fontSize: 30,
          fontWeight: FontWeight.w700,
          color: primary,
        )),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        type: BottomNavigationBarType.shifting,
        selectedItemColor: primary,
        unselectedItemColor: whiteColor,
        backgroundColor: darkPrimary,
        // selectedItemColor: Colors.amber,
        // unselectedItemColor:  Colors.black
      ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: Colors.black45
    )
  );
}
