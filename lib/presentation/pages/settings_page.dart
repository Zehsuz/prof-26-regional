import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ui_kit/ui_kit.dart';

class SettingsPage extends StatelessWidget {
  SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);
    final colors = theme.palette;
    return Scaffold(
      backgroundColor: colors.background,
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: .only(top: 59.h, left: 12.w, right: 20.w, bottom: 44.h),
        child: Column(
          crossAxisAlignment: .stretch,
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
                  'Settings',
                  style: CustomStyles.nunitoBold32.copyWith(color: colors.text),
                ),
              ],
            ),
            Padding(
              padding: .only(left: 2.w,top: 26.h),
              child: Container(
                decoration: BoxDecoration(
                  color: colors.border,
                  borderRadius: .circular(10.r),
                ),
                child: Column(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Padding(
                      padding: .all(10.r),
                      child: Row(
                        spacing: 8.w,
                        children: [
                          Icon(
                            CustomIconsFont.login,
                            size: 24.r,
                            color: colors.icon,
                          ),
                          Text(
                            'Authorization',
                            style: CustomStyles.nunitoMedium18.copyWith(
                              color: colors.text,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Divider(color: colors.block, height: 1.h),
                    Padding(
                      padding: .all(10.r),
                      child: Row(
                        spacing: 8.w,
                        children: [
                          Icon(
                            CustomIconsFont.ruleFolder,
                            size: 24.r,
                            color: colors.icon,
                          ),
                          Text(
                            'Archiving...',
                            style: CustomStyles.nunitoMedium18.copyWith(
                              color: colors.text,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
