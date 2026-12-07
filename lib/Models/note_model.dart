class NoteModel {
  final int id;
  final String title;
  final String description;
  final String date;

  NoteModel({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
  });
}

class NoteList {
  final List<NoteModel> result;

  NoteList({required this.result});

  factory NoteList.fromJson(Map<String, dynamic> json) {
    final dynamic data = json['data'] ?? json['result'] ?? [];
    final temp = (data is List ? data : <dynamic>[]).map<NoteModel>((item) {
      final map = item as Map<String, dynamic>;
      return NoteModel(
        id: map["id"] is int
            ? map["id"] as int
            : int.tryParse(map["id"]?.toString() ?? "") ?? 0,
        title: map["title"]?.toString() ?? "",
        description: map["description"]?.toString() ?? "",
        date: map["date"]?.toString() ?? map["data"]?.toString() ?? "",
      );
    }).toList();

    return NoteList(result: temp);
  }
}
