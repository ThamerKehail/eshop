import 'package:eshop/presentation/resources/color_manager.dart';
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:eshop/presentation/resources/styles_manager.dart';
import 'package:eshop/presentation/resources/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData getAppTheme() {
  return ThemeData(
    //scaffold background color
    scaffoldBackgroundColor: ColorManager.white,
    //main colors
    primaryColor: ColorManager.primary,
    splashColor: ColorManager.white, // ripple effect color
    // card view theme
    cardTheme: CardThemeData(
      color: ColorManager.white,
      shadowColor: ColorManager.grey,
      elevation: AppSize.s4,
    ),
    // app bar theme
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: ColorManager.white,
      elevation: AppSize.s0,
      shadowColor: ColorManager.lightGrey,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: ColorManager.white,
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.dark,
      ),
      titleTextStyle: getRegularStyle(
        fontSize: FontSize.s16,
        color: ColorManager.white,
      ),
    ),
    // elevated button theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        minimumSize: Size(double.infinity, AppSize.s56),
        foregroundColor: ColorManager.lightGrey,
        textStyle: getSemiBoldStyle(
          fontSize: FontSize.s18,
          color: ColorManager.white,
        ),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSize.s16),
        ),
        backgroundColor: ColorManager.primary,
        shadowColor: ColorManager.lightGrey,
      ),
    ),
    // text theme
    textTheme: TextTheme(
      displayLarge: getBoldStyle(
        color: ColorManager.black,
        fontSize: FontSize.s52,
      ),
      headlineLarge: getLightStyle(
        color: ColorManager.darkGrey,
        fontSize: FontSize.s19,
        fontFamily: GoogleFonts.nunitoSans().fontFamily,
      ),
      titleLarge: getBoldStyle(
        color: ColorManager.black,
        fontSize: FontSize.s28,
      ),
      titleMedium: getMediumStyle(
        color: ColorManager.black,
        fontSize: FontSize.s21,
      ),
      titleSmall: getSemiBoldStyle(
        color: ColorManager.black,
        fontSize: FontSize.s15,
      ),
      bodyLarge: getRegularStyle(
        color: ColorManager.grey,
        fontSize: FontSize.s14,
      ),
      bodyMedium: getRegularStyle(
        color: ColorManager.grey,
        fontSize: FontSize.s12,
      ),
    ),
    // form input decoration theme (text form field)
    inputDecorationTheme: InputDecorationTheme(
      fillColor: ColorManager.extraLightGrey,
      filled: true,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppPadding.p20,
        vertical: AppPadding.p18,
      ),
      hintStyle: getMediumStyle(
        color: ColorManager.textLightGrey,
        fontSize: FontSize.s14,
        fontFamily: GoogleFonts.poppins().fontFamily,
      ),
      labelStyle: getMediumStyle(
        color: ColorManager.grey,
        fontSize: FontSize.s14,
      ),
      errorStyle: getRegularStyle(
        color: ColorManager.error,
        fontSize: FontSize.s14,
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: ColorManager.extraLightGrey),
        borderRadius: BorderRadius.circular(AppSize.s59),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: ColorManager.extraLightGrey),
        borderRadius: BorderRadius.circular(AppSize.s59),
      ),
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: ColorManager.error, width: AppSize.s1_5),
        borderRadius: BorderRadius.circular(AppSize.s59),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: ColorManager.extraLightGrey),
        borderRadius: BorderRadius.circular(AppSize.s59),
      ),
    ),
  );
}
