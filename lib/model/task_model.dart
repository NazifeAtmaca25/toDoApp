import 'package:hive/hive.dart';
import 'package:uuid/uuid.dart';
part 'task_model.g.dart';
@HiveType(typeId: 1)
class TaskModel extends HiveObject{
  @HiveField(0)
  final String id;
  @HiveType(typeId: 1)
  String task;
  @HiveType(typeId: 2)
  final DateTime createdTime;
  @HiveType(typeId: 3)
  bool isDone;

  TaskModel({required this.id, required this.task, required this.createdTime, required this.isDone});

  factory TaskModel.create({required String task, required DateTime createdTime}){
    return TaskModel(id: Uuid().v1(), task: task, createdTime: createdTime, isDone: false);
  }


}