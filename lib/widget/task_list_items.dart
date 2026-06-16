import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../model/task_model.dart';

class TaskListItems extends StatefulWidget {
  TaskModel taskModel;

  TaskListItems({super.key, required this.taskModel});

  @override
  State<TaskListItems> createState() => _TaskListItemsState();
}

class _TaskListItemsState extends State<TaskListItems> {
  final TextEditingController _taskController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    _taskController.text=widget.taskModel.task;
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: Offset(0, 4))
        ],
      ),
      child: ListTile(
        leading: GestureDetector(
          onTap: () {
            setState(() {
              widget.taskModel.isDone = !widget.taskModel.isDone;
            });
          },
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.taskModel.isDone ? Colors.green : Colors.white,
              border: Border.all(color: Colors.grey),
            ),
            child: Icon(Icons.check, color: Colors.white,),
          ),
        ),
        title: widget.taskModel.isDone ? Text(widget.taskModel.task,
          style: TextStyle(
              decoration: TextDecoration.lineThrough, color: Colors.grey),):
        TextField(
          controller: _taskController,
          minLines: 1,
          maxLines: null,//uzunluğunun ne kadar olacağını bilemediğimiz zaman kullanabiliriz.
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(border: InputBorder.none),
          onSubmitted: (value){
            if(value.length>3){
              widget.taskModel.task=value;
              setState(() {
              });
            }
          },
        ),
        trailing: Text(
          DateFormat('hh:mm a').format(widget.taskModel.createdTime),
          style: TextStyle(color: Colors.grey, fontSize: 14),
        ),
      ),
    );
  }
}
