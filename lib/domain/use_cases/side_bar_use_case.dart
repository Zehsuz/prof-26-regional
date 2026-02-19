import 'package:application/data/storage/storage.dart';

class SideBarUseCase {
  final Storage _storage = Storage();

  String get countNotes => _storage.countsNotes;

  String get getNameNote => _storage.notesList[0]['name'];
}
