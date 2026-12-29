class Note {
  Note({
    required this.title,
    required this.body,
    this.isDone = false,
  });

  String title;
  String body;
  bool isDone;
}