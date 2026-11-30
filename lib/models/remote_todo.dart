class RemoteTodo {
  final int? id;
  final int userId;
  final String title;
  bool completed;

  RemoteTodo({
    this.id,
    this.userId = 1,
    required this.title,
    this.completed = false,
  });

  factory RemoteTodo.fromJson(Map<String, dynamic> json) {
    return RemoteTodo(
      id: json['id'] as int?,
      userId: (json['userId'] as int?) ?? 1,
      title: (json['title'] ?? '').toString(),
      completed: (json['completed'] as bool?) ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {'userId': userId, 'title': title, 'completed': completed};
  }
}
