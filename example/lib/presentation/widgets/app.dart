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
        final theme = CustomTheme.of(context);
        final colors = theme.palette;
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
          Column(
            spacing: 10.h,
            children: [
              Text('CustomStyles'),
              for (var i in CustomStyles.styleList.entries)
                Text(i.key, style: i.value.copyWith(color: colors.text)),
            ],
          ),
          Column(
            spacing: 10.h,
            children: [
              Text('Icons'),
              for (var i in CustomIconsFont.iconsList)
                Icon(i, size: 32.r, color: colors.icon),
            ],
          ),
          Column(
            spacing: 10.h,
            children: [
              SizedBox.square(
                dimension: 40.r,
                child: CustomButton(
                  type: .icon,
                  icon: Icon(
                    CustomIconsFont.keyboardBackspace,
                    color: colors.icon,
                    size: 24.r,
                  ),
                  onPressed: () {},
                ),
              ),
              SizedBox(
                width: 336.w,
                child: CustomButton(
                  type: .orange,
                  onPressed: () {},
                  text: 'Войти',
                ),
              ),
              SizedBox(
                width: 336.w,
                child: CustomButton(
                  type: .orange,
                  onPressed: null,
                  text: 'Войти',
                ),
              ),
              SizedBox(
                width: 336.w,
                child: CustomButton(
                  type: .error,
                  onPressed: () {},
                  text: 'Войти',
                ),
              ),
              SizedBox(
                width: 336.w,
                child: CustomButton(
                  type: .simple,
                  onPressed: () {},
                  text: 'Войти',
                ),
              ),
            ],
          ),
          Column(
            spacing: 24.h,
            children: [
              SizedBox(
                width: 336.w,
                child: CustomInput(controller: .new(), hint: 'text'),
              ),
              SizedBox(
                width: 336.w,
                child: CustomInput(controller: .new(), hint: 'text'),
              ),
              SizedBox(
                width: 336.w,
                child: CustomInput(
                  controller: .new(text: 'text'),
                  hint: 'text',
                ),
              ),
              SizedBox(
                width: 336.w,
                child: CustomInput(
                  controller: .new(),
                  hint: 'text',
                  error: 'error',
                ),
              ),
              SizedBox(
                width: 336.w,
                child: CustomInput(
                  controller: .new(),
                  hint: 'text',
                  label: 'text',
                ),
              ),
              SizedBox(
                width: 336.w,
                child: CustomInput(
                  controller: .new(text: 'text'),
                  hint: 'text',
                  label: 'text',
                ),
              ),
            ],
          ),
          Column(
            spacing: 24.h,
            children: [
              SizedBox(
                width: 336.w,
                child: CustomPasswordInput(
                  controller: .new(),
                  hint: '********',
                ),
              ),
              SizedBox(
                width: 336.w,
                child: CustomPasswordInput(
                  controller: .new(),
                  hint: '********',
                ),
              ),
              SizedBox(
                width: 336.w,
                child: CustomPasswordInput(
                  controller: .new(text: '12345678'),
                  hint: '********',
                ),
              ),
              SizedBox(
                width: 336.w,
                child: CustomPasswordInput(
                  controller: .new(),
                  hint: '********',
                  error: 'Введите пароль',
                ),
              ),
              SizedBox(
                width: 336.w,
                child: CustomPasswordInput(
                  controller: .new(),
                  hint: '********',
                  label: 'Пароль',
                ),
              ),
              SizedBox(
                width: 336.w,
                child: CustomPasswordInput(
                  controller: .new(text: '12345678'),
                  hint: '********',
                  label: 'Пароль',
                ),
              ),
            ],
          ),
        ];
      },
    );
  }
}
