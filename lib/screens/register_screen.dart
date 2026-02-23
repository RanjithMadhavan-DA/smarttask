import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/register_controller.dart';
import '../models/task_model.dart';
import 'package:intl/intl.dart';

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  TextEditingController _idController = TextEditingController();
  TextEditingController _titleController = TextEditingController();
  TextEditingController _descriptionController = TextEditingController();
  TextEditingController _dueDateController = TextEditingController();

  final _taskRegisterController = Get.put(TaskRegisterController());

  //Dropdown Priority
  String priorityValue = 'Low';
  List<String> priorityList = ['Low', 'Medium', 'High'];

  String categoryValue = 'Work';
  List<String> categoryList = [
    'Work',
    'Personal',
    'Health',
    'Finance',
    'Education',
    'Shopping',
    'Travel',
    'Others',
  ];

  //date picker

  // DateTime selectedDate = DateTime.now();

  // Function to show the date picker dialog
  Future<void> _selectDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _dueDateController.text = DateFormat('yyyy-MM-dd').format(picked);
        ;
      });
    }
  }

  void initState() {
    super.initState();
    setState(() {
      _taskRegisterController.createService();
    });
  }

  //func_setREGISTER
  func_set() async {
    if (_titleController.text.isEmpty ||
        _descriptionController.text.isEmpty ||
        _dueDateController.text.isEmpty) {
      Get.snackbar("Error", "All fields are required");
      return;
    }

    SmartTaskModel taskModel = SmartTaskModel();

    taskModel.title = _titleController.text;
    taskModel.description = _descriptionController.text;
    taskModel.priority = priorityValue;
    taskModel.category = categoryValue;
    taskModel.due_date = DateTime.parse(_dueDateController.text);
    taskModel.create_at = DateTime.now();
    taskModel.update_at = DateTime.now();
    taskModel.is_completed = 'false';

    await _taskRegisterController.insertService(taskModel);
    // String jsonData = jsonEncode(taskModel);
    // print(jsonData);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Task Successful Registered"),
        backgroundColor: Colors.green,
      ),
    );

    _clearFields();
  }

  //CLEAR
  void _clearFields() {
    _titleController.clear();
    _descriptionController.clear();
    _dueDateController.clear();
    priorityValue = 'Low';
    categoryValue = 'Work';
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Register Screen')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            TextField(
              controller: _titleController,
              decoration: InputDecoration(hintText: 'Title'),
            ),
            SizedBox(height: 12),
            TextField(
              controller: _descriptionController,
              decoration: InputDecoration(hintText: 'description'),
            ),

            SizedBox(height: 12),
            priorityList.isEmpty
                ? CircularProgressIndicator()
                : DropdownButton<String>(
                    value: priorityValue,
                    icon: Icon(Icons.keyboard_arrow_down),
                    items: priorityList.map<DropdownMenuItem<String>>((
                      String value,
                    ) {
                      return DropdownMenuItem(value: value, child: Text(value));
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        priorityValue = newValue!;
                      });
                    },
                  ),
            SizedBox(height: 12),
            categoryList.isEmpty
                ? CircularProgressIndicator()
                : DropdownButton<String>(
                    value: categoryValue,
                    icon: Icon(Icons.keyboard_arrow_down),
                    items: categoryList.map<DropdownMenuItem<String>>((
                      String value,
                    ) {
                      return DropdownMenuItem(value: value, child: Text(value));
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        categoryValue = newValue!;
                      });
                    },
                  ),
            SizedBox(height: 12),
            TextField(
              controller: _dueDateController,
              decoration: InputDecoration(
                labelText: 'Due Date',
                filled: true,
                prefixIcon: Icon(Icons.calendar_today),
                enabledBorder: OutlineInputBorder(borderSide: BorderSide.none),
              ),
              readOnly: true,
              onTap: () {
                _selectDate();
              },
            ),
            SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                func_set();
              },
              child: Text('Submit'),
            ),
          ],
        ),
      ),
    );
  }
}
