class Note {
  int? id;
  String content;

  Note({this.id, required this.content});

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(content: map['content'] as String, id: map['id'] as int);
  }

  Map<String, dynamic> toMap() {
    return {
      'content' : content
    }; 
  }
}
