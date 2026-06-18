import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';
import 'package:todo_app/data/local_storage.dart';
import 'package:todo_app/helper/translation_helper.dart';
import 'package:todo_app/main.dart';
import 'package:todo_app/model/task_model.dart';
import 'package:todo_app/widget/task_list_items.dart';

import '../widget/custom_search_delegate.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late List<TaskModel> _allTasks;
  late LocalStorage _localStorage;

  @override
  void initState() {
    super.initState();
    _localStorage=locator<LocalStorage>();
    _getAllTaskFromDb();
    _allTasks = <TaskModel>[];
    _allTasks.add(TaskModel.create(task: "deneme", createdTime: DateTime.now()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: GestureDetector(
          onTap: () {
            _showAddTaskSheet();
          },
          child: Text("title").tr(),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {
              _showAddTaskSheet();
            },
            icon: Icon(Icons.add),
          ),
          IconButton(onPressed: () {
            _showSearchPage();
          }, icon: Icon(Icons.search)),
        ],
      ),

      body: _allTasks.isNotEmpty
          ? ListView.builder(
              itemCount: _allTasks.length,
              itemBuilder: (context, index) {
                var oAnkiTask = _allTasks[index];
                return Dismissible(
                  key: Key(oAnkiTask.id),
                  background: Container(
                    color: Colors.red,
                    child: Row(
                      children: [
                        Icon(Icons.delete, color: Colors.white),
                        SizedBox(width: 5),
                        Text(
                          "Görev silindi",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  onDismissed: (direction) async {
                    _allTasks.removeAt(index);
                    await _localStorage.deleteTask(task: oAnkiTask);
                    setState(() {});
                  },
                  child: TaskListItems(taskModel: oAnkiTask)
                );
              },
            )
          : Center(child: Text("empty_task_list").tr()),
    );
  }

  Future<dynamic> _showAddTaskSheet() {
    return showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return Container(
          width: MediaQuery.of(context).size.width,
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: ListTile(
            title: TextField(
              autofocus: true,
              style: TextStyle(fontSize: 20),
              decoration: InputDecoration(
                hintText: "add_task".tr(),
                border: InputBorder.none,
              ),
              onSubmitted: (value) {
                Navigator.of(context).pop();
                if (value.length > 3) {
                  DatePicker.showTimePicker(
                    context,
                    locale: TranslationHelper.getDeviceLanguage(context),
                    showSecondsColumn: false,
                    onConfirm: (time) async {
                      var yeniEklenecekGorev = TaskModel.create(
                        task: value,
                        createdTime: time,
                      );
                      _allTasks.add(yeniEklenecekGorev);
                      await _localStorage.addTask(task: yeniEklenecekGorev);
                      setState(() {});
                    },
                  );
                }
              },
            ),
          ),
        );
      },
    );
  }

  void _getAllTaskFromDb() async{
    _allTasks=await _localStorage.getAllTask();
    setState(() {

    });
  }

  Future<void> _showSearchPage() async {
    await showSearch(context: context, delegate: CustomSearchDelegate(allTask: _allTasks));
    //Shows a full screen search page and returns the search result selected by the user when the page is closed.
    _getAllTaskFromDb();
  }
}

