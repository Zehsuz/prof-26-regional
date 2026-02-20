import 'package:application/domain/use_cases/ai_use_case.dart';
import 'package:application/domain/use_cases/login_use_case.dart';
import 'package:application/domain/use_cases/query_use_case.dart';
import 'package:application/domain/use_cases/settings_ai_use_case.dart';
import 'package:application/domain/use_cases/settings_profile_use_case.dart';
import 'package:application/domain/use_cases/side_bar_use_case.dart';
import 'package:application/domain/use_cases/sign_use_case.dart';
import 'package:application/presentation/widgets/app.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

QueryUseCase queryUseCase = QueryUseCase(
  dio: Dio(.new(baseUrl: 'http://188.127.227.228:8080/api')),
);
AiUseCase aiUseCase = AiUseCase(
  apiKey:
      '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',
  dio: Dio(.new(baseUrl: 'https://openrouter.ai/api')),
);

SideBarUseCase sideBarUseCase = SideBarUseCase(queryUseCase: queryUseCase);
SignUpUseCase signUpUseCase = SignUpUseCase(queryUseCase: queryUseCase);
LoginUseCase loginUseCase = LoginUseCase(queryUseCase: queryUseCase);
SettingsProfileUseCase settingsProfileUseCase = SettingsProfileUseCase(
  queryUseCase: queryUseCase,
);
SettingsAiUseCase settingsAiUseCase = SettingsAiUseCase(aiUseCase: aiUseCase);

void main() {
  runApp(App());
}
