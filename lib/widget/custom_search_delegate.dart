import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:todo_app/main.dart';
import 'package:todo_app/model/task_model.dart';
import 'package:todo_app/widget/task_list_items.dart';

import '../data/local_storage.dart';

class CustomSearchDelegate extends SearchDelegate {
  final List<TaskModel> allTask;

  CustomSearchDelegate({required this.allTask});

  @override
  List<Widget>? buildActions(BuildContext context) {
    // rearch bardaki sağ kısmı temsil eder
    return [
      IconButton(onPressed: () {
        query.isEmpty ? null : query = '';
      }, icon: Icon(Icons.clear))
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    //sol kısmı
    return GestureDetector(
      onTap: () {
        close(context,
            null); //Closes the search page and returns to the underlying route.
      },
      child: Icon(Icons.arrow_back_ios, color: Colors.black, size: 24,),
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    List<TaskModel> filteredList = allTask.where((gorev) =>
        gorev.task.toLowerCase().contains(query.toLowerCase())).toList();
    return filteredList.length > 0 ? ListView.builder(
      itemBuilder: (context, index) {
        var oAnkiTask = filteredList[index];
        return Dismissible(
            key: Key(oAnkiTask.id),
            background: Container(
              color: Colors.red,
              child: Row(
                children: [
                  Icon(Icons.delete, color: Colors.white),
                  SizedBox(width: 5),
                  Text(
                    "remove_task".tr(),
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            onDismissed: (direction) async {
              filteredList.removeAt(index);
              await locator<LocalStorage>().deleteTask(task: oAnkiTask);
            },
            child: TaskListItems(taskModel: oAnkiTask)
        );
      }, itemCount: filteredList.length,) : Center(child: Text("search_not_found").tr(),);
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    return Container();
  }
}