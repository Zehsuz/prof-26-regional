import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ui_kit/ui_kit.dart';

class CustomPasswordInput extends CustomInput {
  const CustomPasswordInput({
    super.key,
    super.hint,
    super.label,
    super.error,
    required super.controller,
  });

  @override
  State<CustomInput> createState() => _CustomPasswordInputState();
}

class _CustomPasswordInputState extends State<CustomInput>
    with StateCustomInput {
  bool _isObscured = true;

  @override
  Widget buildTextField(BuildContext context) {
    final theme = CustomTheme.of(context);
    final colors = theme.palette;
    return Stack(
      alignment: .centerRight,
      children: [
        TextField(
          controller: widget.controller,
          cursorColor: colors.accent,
          cursorWidth: 2.w,
          cursorHeight: 20.h,
          obscureText: _isObscured,
          obscuringCharacter: '*',
          style: CustomStyles.nunitoRegular12.copyWith(color: colors.text),
          decoration: InputDecoration(
            contentPadding: .symmetric(vertical: 16.h, horizontal: 12.w),
            filled: true,
            fillColor: widget.error == null
                ? colors.block
                : colors.error.withAlpha(0x4D),
            isDense: true,
            hintText: widget.hint,
            hintStyle: CustomStyles.nunitoRegular12.copyWith(
              color: colors.hint,
            ),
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
        ),
        GestureDetector(
          onTap: () {
            setState(() {
              _isObscured = !_isObscured;
            });
          },
          child: Padding(
            padding: .all(12.r),
            child: Icon(
              _isObscured ? CustomIconsFont.eyeOff : CustomIconsFont.eye,
              size: 24.r,
              color: colors.icon,
            ),
          ),
        ),
      ],
    );
  }
}
