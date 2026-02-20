import 'package:application/presentation/pages/settings_ai_page.dart';
import 'package:application/presentation/pages/settings_profile_page.dart';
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
            Column(
              spacing: 10.h,
              children: [
                CustomButton(
                  type: .simple,
                  onPressed: () {
                    Get.to(SettingsProfilePage());
                  },
                  text: 'Profile settings',
                ),
                CustomButton(
                  type: .simple,
                  onPressed: () {
                    // Get.to(SettingsAiPage());
                  },
                  text: 'Settings AI',
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
