import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:learning/models/todo_model.dart';

class Todonotifier extends Notifier<List<TodoModel>> {
  @override
  List<TodoModel> build(){
    return [];
  }

  void addtodo(TodoModel todo){

    state=[...state,todo];

  }
}