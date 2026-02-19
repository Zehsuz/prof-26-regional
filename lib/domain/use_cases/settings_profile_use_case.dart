import 'package:application/domain/use_cases/query_use_case.dart';

class SettingsProfileUseCase {
  final QueryUseCase _queryUseCase;

  SettingsProfileUseCase({required QueryUseCase queryUseCase})
    : _queryUseCase = queryUseCase;

  String get getEmail => '${_queryUseCase.lastAuth?.record.email}';
}
