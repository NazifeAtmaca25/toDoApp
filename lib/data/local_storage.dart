import 'package:hive/hive.dart';
import 'package:todo_app/model/task_model.dart';

abstract class LocalStorage {
  Future<void> addTask({required TaskModel task});
  Future<TaskModel?> getTask({required String id});
  Future<List<TaskModel>> getAllTask();
  Future<bool> deleteTask({required TaskModel task});
  Future<TaskModel> updateTask({required TaskModel task});
}

class HiveStorage implements LocalStorage {
  late Box<TaskModel> _taskBox;

  HiveStorage(){
    _taskBox=Hive.box('tasks');
  }
  @override
  Future<void> addTask({required TaskModel task}) async {
    await _taskBox.put(task.id, task);
  }

  @override
  Future<bool> deleteTask({required TaskModel task}) async {
    await task.delete();
    return true;
  }

  @override
  Future<List<TaskModel>> getAllTask() async {
    List<TaskModel> _allTask=[];
    _allTask=await _taskBox.values.toList();
    if(_allTask.isNotEmpty){
      _allTask.sort((TaskModel a, TaskModel b)=> b.createdTime.compareTo(a.createdTime));
    }
    return _allTask;
  }

  @override
  Future<TaskModel?> getTask({required String id}) async{
    if(_taskBox.containsKey(id)){
      return  _taskBox.get(id);
    }else{
      return null;
    }
  }

  @override
  Future<TaskModel> updateTask({required TaskModel task}) async {
    await task.save();
    return task;
  }

}