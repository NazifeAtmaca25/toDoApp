import 'package:uuid/uuid.dart';
class TaskModel {
  final String id;
  String task;
  final DateTime createdTime;
  bool isDone;

  TaskModel({required this.id, required this.task, required this.createdTime, required this.isDone});

  factory TaskModel.create({required String task, required DateTime createdTime}){
    return TaskModel(id: Uuid().v1(), task: task, createdTime: createdTime, isDone: false);
  }


}