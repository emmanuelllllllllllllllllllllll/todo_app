class Task {
  final String content;
  final DateTime timestamp;
  final bool done;

  Task({required this.content, required this.timestamp, required this.done});

  // turns a Task into a map so Hive can store it
  Map toMap() {
    return {'content': content, 'timestamp': timestamp, 'done': done};
  }

  // turns a stored map back into a Task
  factory Task.fromMap(Map task) {
    return Task(
      content: task['content'],
      timestamp: task['timestamp'],
      done: task['done'],
    );
  }
}