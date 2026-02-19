import 'package:application/presentation/pages/sidebar_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:ui_kit/ui_kit.dart';

class NotePage extends StatelessWidget {
  final _text = TextEditingController(text: 'text');

  NotePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);
    final colors = theme.palette;
    return Scaffold(
      backgroundColor: colors.background,
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: .only(top: 62.h, left: 20.w, right: 20.w, bottom: 44.h),
        child: Column(
          mainAxisAlignment: .spaceBetween,
          crossAxisAlignment: .stretch,
          children: [
            Padding(
              padding: .only(bottom: 20.h),
              child: Text(
                textAlign: .center,
                'Untitled',
                style: CustomStyles.nunitoMedium14.copyWith(color: colors.hint),
              ),
            ),
            Expanded(
              child: TextField(
                maxLines: null,
                controller: _text,
                style: CustomStyles.nunitoMedium18.copyWith(
                  color: colors.textSecondary,
                ),
                decoration: InputDecoration(
                  contentPadding: .zero,
                  enabledBorder: .none,
                  focusedBorder: .none,
                ),
              ),
            ),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.to(SideBarPage());
                  },
                  child: Icon(CustomIconsFont.sidebarOff, size: 32.r),
                ),
                Icon(CustomIconsFont.hamburgerMenu, size: 32.r),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

