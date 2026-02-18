import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ui_kit/ui_kit.dart';

import '../pages/note_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: .new(376, 832),
      child: GetMaterialApp(
        theme: ThemeData.light().copyWith(
          extensions: [CustomTheme(palette: LightPalette())],
        ),
        darkTheme: ThemeData.dark().copyWith(
          extensions: [CustomTheme(palette: DarkPalette())],
        ),
        debugShowCheckedModeBanner: false,
        home: NotePage(),
      ),
    );
  }
}
