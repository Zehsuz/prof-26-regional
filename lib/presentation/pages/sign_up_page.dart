import 'package:application/main.dart';
import 'package:application/presentation/widgets/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:ui_kit/ui_kit.dart';

import 'login_page.dart';

class SignUpPage extends StatelessWidget {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _passwordConfirm = TextEditingController();

  SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = CustomTheme.of(context);
    final colors = theme.palette;
    return Scaffold(
      backgroundColor: colors.background,
      resizeToAvoidBottomInset: false,
      body: Padding(
        padding: .only(top: 62.h, left: 20.w, right: 20.w, bottom: 48.h),
        child: Column(
          mainAxisAlignment: .spaceBetween,
          crossAxisAlignment: .stretch,
          children: [
            Column(
              mainAxisAlignment: .start,
              spacing: 0.h,
              crossAxisAlignment: .stretch,
              children: [
                Row(
                  mainAxisAlignment: .spaceBetween,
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
                          size: 24.r,
                          color: colors.icon,
                        ),
                      ),
                    ),
                    Text(
                      textAlign: .right,
                      'Создать аккаунт',
                      style: CustomStyles.nunitoBold32.copyWith(
                        color: colors.text,
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: .only(top: 14.h, bottom: 48.h),
                  child: Text(
                    textAlign: .right,
                    'Создайте аккаунт, чтобы начать',
                    style: CustomStyles.nunitoMedium16.copyWith(
                      color: colors.text,
                    ),
                  ),
                ),
                Column(
                  spacing: 14.h,
                  children: [
                    SizedBox(
                      width: 336.w,
                      child: CustomInput(
                        controller: _email,
                        label: 'Е-mail',
                        hint: 'example@gmail.com',
                      ),
                    ),
                    SizedBox(
                      width: 336.w,
                      child: CustomPasswordInput(
                        controller: _password,
                        label: 'Пароль',
                        hint: '********',
                      ),
                    ),
                    SizedBox(
                      width: 336.w,
                      child: CustomPasswordInput(
                        controller: _passwordConfirm,
                        label: 'Повторите пароль',
                        hint: '********',
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Column(
              mainAxisAlignment: .spaceBetween,
              spacing: 29.h,
              children: [
                SizedBox(
                  width: 336.w,
                  child: CustomButton(
                    onPressed: _processSignUp,
                    type: .orange,
                    text: 'Зарегистрироваться',
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Get.to(LoginPage());
                  },
                  child: Text(
                    'Уже есть аккаунт?',
                    style: CustomStyles.nunitoRegular12.copyWith(
                      color: colors.text,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _processSignUp() async {
    await signUpUseCase.signup(
      onResponse: (_) {
        Get.close(2);
      },
      onError: (e) => showError(e),
      email: _email.text,
      password: _password.text,
      passwordConfirm: _passwordConfirm.text,
    );
  }
}
