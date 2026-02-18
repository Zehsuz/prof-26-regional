import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomStyles {
  static String get _package => 'ui_kit';

  static String get _nunitoFamily => 'Nunito';

  static Map<String, TextStyle> get styleList => {
    'Nunito Bold 32': nunitoBold32,
    'Nunito Medium 24': nunitoMedium24,
    'Nunito Medium 22': nunitoMedium22,
    'Nunito ExtraLight 20': nunitoExtraLight20,
    'Nunito Medium 18': nunitoMedium18,
    'Nunito Light 18': nunitoLight18,
    'Nunito Medium 16': nunitoMedium16,
    'Nunito Light 16': nunitoLight16,
    'Nunito Medium 14': nunitoMedium14,
    'Nunito Light 14': nunitoLight14,
    'Nunito Regular 12': nunitoRegular12,
    'Nunito Medium 11': nunitoMedium11,
  };

  static TextStyle get nunitoBold32 => TextStyle(
    package: _package,
    fontFamily: _nunitoFamily,
    fontSize: 32.sp,
    fontWeight: .w700,
  );

  static TextStyle get nunitoMedium24 => TextStyle(
    package: _package,
    fontFamily: _nunitoFamily,
    fontSize: 24.sp,
    fontWeight: .w500,
  );

  static TextStyle get nunitoMedium22 => TextStyle(
    package: _package,
    fontFamily: _nunitoFamily,
    fontSize: 22.sp,
    fontWeight: .w500,
  );

  static TextStyle get nunitoExtraLight20 => TextStyle(
    package: _package,
    fontFamily: _nunitoFamily,
    fontSize: 20.sp,
    fontWeight: .w200,
  );

  static TextStyle get nunitoMedium18 => TextStyle(
    package: _package,
    fontFamily: _nunitoFamily,
    fontSize: 18.sp,
    fontWeight: .w500,
  );

  static TextStyle get nunitoLight18 => TextStyle(
    package: _package,
    fontFamily: _nunitoFamily,
    fontSize: 18.sp,
    fontWeight: .w300,
  );

  static TextStyle get nunitoMedium16 => TextStyle(
    package: _package,
    fontFamily: _nunitoFamily,
    fontSize: 16.sp,
    fontWeight: .w500,
  );

  static TextStyle get nunitoLight16 => TextStyle(
    package: _package,
    fontFamily: _nunitoFamily,
    fontSize: 16.sp,
    fontWeight: .w300,
  );

  static TextStyle get nunitoMedium14 => TextStyle(
    package: _package,
    fontFamily: _nunitoFamily,
    fontSize: 14.sp,
    fontWeight: .w500,
  );

  static TextStyle get nunitoLight14 => TextStyle(
    package: _package,
    fontFamily: _nunitoFamily,
    fontSize: 14.sp,
    fontWeight: .w300,
  );

  static TextStyle get nunitoRegular12 => TextStyle(
    package: _package,
    fontFamily: _nunitoFamily,
    fontSize: 12.sp,
    fontWeight: .w400,
  );

  static TextStyle get nunitoMedium11 => TextStyle(
    package: _package,
    fontFamily: _nunitoFamily,
    fontSize: 11.sp,
    fontWeight: .w500,
  );
}
