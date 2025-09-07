import 'package:hive_flutter/hive_flutter.dart';

class ToDoDataBase {
  List toDoList = [];

  // reference our Hive box
  final _myBox = Hive.box("mybox");

  // run this method if this is the 1st time ever opening this app
  void createInitialData() {
    toDoList = [
      ["Make Breakfast", false],
      ["Do Exercise", false],
    ];
    _myBox.put("TODOLIST", toDoList); // ✅ save to Hive immediately
  }

  // load the data from the database
  void loadData() {
    toDoList = _myBox.get("TODOLIST");
  }

  // update the database
  void updateDatabase() {
    _myBox.put("TODOLIST", toDoList);
  }
}
