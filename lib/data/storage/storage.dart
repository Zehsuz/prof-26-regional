import 'package:net_service/net_service.dart';

class Storage {
  int get countsNotes => 0;

  List<NoteModel> get notesList => [
    .new(
      id: "test",
      user: "RELATION_RECORD_ID",
      name: "Selected",
      text: "test",
      created: DateTime.now(),
      updated: DateTime.now(),
    ),
    .new(
      id: "test",
      user: "RELATION_RECORD_ID",
      name: "Unselected",
      text: "test",
      created: DateTime.now(),
      updated: DateTime.now(),
    ),
  ];
}
