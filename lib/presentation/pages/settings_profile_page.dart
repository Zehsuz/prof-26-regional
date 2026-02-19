import 'package:application/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ui_kit/ui_kit.dart';

class SettingsProfilePage extends StatelessWidget {
  final _getEmail = TextEditingController(
    text: settingsProfileUseCase.getEmail,
  );

  SettingsProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);
    final colors = theme.palette;
    return Scaffold(
      backgroundColor: colors.background,
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: .only(top: 59.h, left: 12.w, right: 20.w, bottom: 93.h),
        child: Column(
          mainAxisAlignment: .spaceBetween,
          crossAxisAlignment: .stretch,
          children: [
            Padding(
              padding: .only(left: 8.w),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: .spaceBetween,
                    crossAxisAlignment: .start,
                    children: [
                      SizedBox.square(
                        dimension: 40.r,
                        child: CustomButton(
                          type: .icon,
                          onPressed: () {
                            Get.back();
                          },
                          icon: Icon(
                            CustomIconsFont.keyboardBackspace,
                            color: colors.icon,
                            size: 24.r,
                          ),
                        ),
                      ),
                      Text(
                        textAlign: .end,
                        'Profile settings',
                        style: CustomStyles.nunitoBold32.copyWith(
                          color: colors.text,
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: .only(top: 45.h, bottom: 63.h),
                    child: CustomInput(controller: _getEmail),
                  ),
                  Column(
                    spacing: 24.h,
                    children: [
                      SizedBox(
                        width: 336.w,
                        child: CustomButton(
                          type: .orange,
                          onPressed: () {},
                          text: 'Сменить почту',
                        ),
                      ),
                      SizedBox(
                        width: 336.w,
                        child: CustomButton(
                          type: .orange,
                          onPressed: () {},
                          text: 'Сменить пароль',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: .only(left: 8.w),
              child: SizedBox(
                width: 336.w,
                child: CustomButton(
                  type: .error,
                  onPressed: () {
                    Get.to(SettingsProfilePage());
                  },
                  text: 'Выйти',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
