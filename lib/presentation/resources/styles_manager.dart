
import 'package:eshop/presentation/resources/font_manager.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

TextStyle _getTextStyle(double fontSize, FontWeight fontWeight, Color color, {String? fontFamily}) {
  return TextStyle(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    fontFamily: fontFamily ?? GoogleFonts.raleway().fontFamily,
  );
}
//regular style
TextStyle getRegularStyle({double fontSize = FontSize.s14, required Color color, String? fontFamily}) {
  return _getTextStyle(fontSize, FontWeightManager.regular, color, fontFamily: fontFamily);
}
//light style
TextStyle getLightStyle({double fontSize = FontSize.s14, required Color color ,String? fontFamily}) {
  return _getTextStyle(fontSize, FontWeightManager.light, color , fontFamily: fontFamily);
}
//medium style
TextStyle getMediumStyle({double fontSize = FontSize.s14, required Color color ,String? fontFamily}) {
  return _getTextStyle(fontSize, FontWeightManager.medium, color , fontFamily: fontFamily);
}
//bold style
TextStyle getBoldStyle({double fontSize = FontSize.s14, required Color color ,String? fontFamily}) {
  return _getTextStyle(fontSize, FontWeightManager.bold, color , fontFamily: fontFamily);
}
//semi bold style
TextStyle getSemiBoldStyle({double fontSize = FontSize.s14, required Color color ,String? fontFamily}) {
  return _getTextStyle(fontSize, FontWeightManager.semiBold, color , fontFamily: fontFamily);
}

 