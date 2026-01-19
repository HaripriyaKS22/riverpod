import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

@immutable
class TodoModel {
  final String title;
  final bool completed;

  const TodoModel({
    required this.title,
    required this.completed,
  });

  // 
  TodoModel copyWith({
    String? title,
    bool? completed,
  })
  {
    return TodoModel(
      title: title ?? this.title, 
      completed: completed ?? this.completed);
  }
}
