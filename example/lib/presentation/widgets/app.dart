import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ui_kit/ui_kit.dart';

class App extends StatefulWidget {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  final _lightPalette = LightPalette();
  final _darkPalette = DarkPalette();

  @override
  Widget build(BuildContext context) {
    return MaterialAppWrapper(
      widgets: (context) {
        return [
          Row(
            mainAxisAlignment: .spaceEvenly,
            children: [
              Column(
                spacing: 10.h,
                children: [
                  Text(_darkPalette.toString()),
                  for (var color in _darkPalette.colorsList)
                    Container(width: 100.r, height: 100.r, color: color),
                ],
              ),
              Column(
                spacing: 10.h,
                children: [
                  Text(_lightPalette.toString()),
                  for (var color in _lightPalette.colorsList)
                    Container(width: 100.r, height: 100.r, color: color),
                ],
              ),
            ],
          ),
        ];
      },
    );
  }
}
