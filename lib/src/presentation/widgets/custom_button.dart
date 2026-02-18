import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../ui_kit.dart';

enum Type { icon, orange, error, simple }

class CustomButton extends StatelessWidget {
  final Type type;
  final String? text;
  final Icon? icon;
  final Function()? onPressed;

  const CustomButton({
    super.key,
    required this.type,
    this.text,
    this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);
    final colors = theme.palette;
    return type == .icon
        ? FilledButton(
            onPressed: onPressed,
            style: FilledButton.styleFrom(
              padding: .all(8.r),
              backgroundColor: colors.block,
              shape: RoundedRectangleBorder(
                side: BorderSide(color: Colors.transparent, width: 0.r),
                borderRadius: .circular(10.r),
              ),
            ),
            child: icon,
          )
        : FilledButton(
            onPressed: onPressed,
            style: FilledButton.styleFrom(
              padding: .symmetric(vertical: 13.h),
              backgroundColor: type == .orange ? colors.button : colors.block,
              disabledBackgroundColor: type == .orange
                  ? colors.buttonInactive
                  : null,
              shape: RoundedRectangleBorder(
                side: BorderSide(color: colors.border, width: 1.r),
                borderRadius: .circular(10.r),
              ),
            ),
            child: Text(
              text!,
              style: CustomStyles.nunitoMedium16.copyWith(
                color: type == .error ? colors.error : colors.text,
              ),
            ),
          );
  }
}
