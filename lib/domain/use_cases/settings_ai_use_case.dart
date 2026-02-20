import 'package:application/domain/use_cases/ai_use_case.dart';

class SettingsAiUseCase {
  final AiUseCase _aiUseCase;

  SettingsAiUseCase({
    required AiUseCase aiUseCase,
  }) : _aiUseCase = aiUseCase;

  String get getToken => _aiUseCase.apiKey;
}
