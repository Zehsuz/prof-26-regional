import 'package:application/data/storage/storage.dart';
import 'package:application/domain/use_cases/query_use_case.dart';

class SideBarUseCase {
  final Storage _storage = Storage();
  final QueryUseCase _queryUseCase;

  SideBarUseCase({required QueryUseCase queryUseCase})
    : _queryUseCase = queryUseCase;

  Future<void> getNotesListLength({
    required Function(int) onResponse,
    required Function(String) onError,
  }) async {
    if (_queryUseCase.lastAuth != null) {
      await _queryUseCase.getNotesList(
        onResponse: (result) async {
          return await onResponse(result.length);
        },
        onError: onError,
      );
    } else {
      try {
        return await onResponse(_storage.notesList.length);
      } on Exception {
        return await onResponse(_storage.countsNotes);
      }
    }
  }

  String get getNameNote => _storage.notesList[0].name;
}
