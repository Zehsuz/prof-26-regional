import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_service/ai_service.dart';

BaseUseCase _useCase = BaseUseCase(
  apiKey:
      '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',
  dio: Dio(.new(baseUrl: 'https://openrouter.ai/api')),
);

void onResponse<T>(dynamic obj) {
  stdout.writeln(obj.toString());
  expect(obj, isInstanceOf<T>());
}

void onError(String e) => fail(e);

void main() {
  group('AiService', () {
    test('signUp', () async {
      await _useCase.aiRequest(
        onResponse: onResponse<String>,
        onError: onError,
        model: "openrouter/free",
        message: 'кто ты воин?',
      );
    });
  });
}
