import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ui_kit/src/presentation/theme/extension.dart';
import 'package:ui_kit/ui_kit.dart';

class MaterialAppWrapper extends StatelessWidget {
  final List<Widget> Function(BuildContext) widgets;

  const MaterialAppWrapper({super.key, required this.widgets});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: .new(376, 832),
      child: MaterialApp(
        theme: ThemeData.light().copyWith(
          extensions: [CustomTheme(palette: LightPalette())],
        ),
        darkTheme: ThemeData.dark().copyWith(
          extensions: [CustomTheme(palette: DarkPalette())],
        ),
        debugShowCheckedModeBanner: false,
        home: Builder(
          builder: (context) {
            final theme = CustomTheme.of(context);
            final colors = theme.palette;
            return Scaffold(
              backgroundColor: colors.background,
              body: Padding(
                padding: .symmetric(vertical: 40.h),
                child: SingleChildScrollView(
                  child: Column(spacing: 20.h, children: widgets(context)),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
