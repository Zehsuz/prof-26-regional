import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ui_kit/ui_kit.dart';

class CustomInput extends StatefulWidget {
  final String? hint;
  final String? label;
  final String? error;
  final TextEditingController controller;

  const CustomInput({
    super.key,
    this.hint,
    this.label,
    this.error,
    required this.controller,
  });

  @override
  State<CustomInput> createState() => _CustomInputState();
}

class _CustomInputState extends State<CustomInput> with StateCustomInput {}

mixin StateCustomInput implements State<CustomInput> {
  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);
    final colors = theme.palette;
    return Column(
      crossAxisAlignment: .stretch,
      spacing: 8.h,
      children: [
        if (widget.label != null)
          Text(
            textAlign: .start,
            widget.label!,
            style: CustomStyles.nunitoMedium14.copyWith(
              color: colors.textSecondary,
            ),
          ),
        buildTextField(context),
        if (widget.error != null)
          Text(
            textAlign: .start,
            widget.error!,
            style: CustomStyles.nunitoRegular12.copyWith(color: colors.error),
          ),
      ],
    );
  }

  Widget buildTextField(BuildContext context) {
    final theme = CustomTheme.of(context);
    final colors = theme.palette;
    return TextField(
      controller: widget.controller,
      cursorColor: colors.accent,
      cursorWidth: 2.w,
      cursorHeight: 20.h,
      style: CustomStyles.nunitoRegular12.copyWith(color: colors.text),
      decoration: InputDecoration(
        contentPadding: .symmetric(vertical: 16.h, horizontal: 12.w),
        filled: true,
        fillColor: widget.error == null
            ? colors.block
            : colors.error.withAlpha(0x4D),
        isDense: true,
        hintText: widget.hint,
        hintStyle: CustomStyles.nunitoRegular12.copyWith(color: colors.hint),
        enabledBorder: OutlineInputBorder(
          borderRadius: .circular(10.r),
          borderSide: BorderSide(
            width: 1.r,
            color: widget.error == null ? colors.border : colors.error,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: .circular(10.r),
          borderSide: BorderSide(
            width: 1.r,
            color: widget.error == null ? colors.border : colors.error,
          ),
        ),
      ),
    );
  }
}
