import 'package:application/domain/use_cases/login_use_case.dart';
import 'package:application/domain/use_cases/query_use_case.dart';
import 'package:application/domain/use_cases/settings_profile_use_case.dart';
import 'package:application/domain/use_cases/side_bar_use_case.dart';
import 'package:application/domain/use_cases/sign_use_case.dart';
import 'package:application/presentation/widgets/app.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

QueryUseCase queryUseCase = QueryUseCase(
  dio: Dio(.new(baseUrl: 'http://188.127.227.228:8080/api')),
);

SideBarUseCase sideBarUseCase = SideBarUseCase(queryUseCase: queryUseCase);
SignUpUseCase signUpUseCase = SignUpUseCase(queryUseCase: queryUseCase);
LoginUseCase loginUseCase = LoginUseCase(queryUseCase: queryUseCase);
SettingsProfileUseCase settingsProfileUseCase = SettingsProfileUseCase(
  queryUseCase: queryUseCase,
);

void main() {
  runApp(App());
}
