// import 'dart:convert';

import 'package:flutter/material.dart';
// import 'package:myfinance/screens/loan_pay.dart';
// import 'package:path/path.dart';
import '../controller/register_controller.dart';
import '../models/task_model.dart';
import 'package:get/get.dart';
// import 'package:uuid/uuid.dart';
// import '../screens/list_loan.dart';
// import '../screens/transaction_page.dart';
import '../screens/register_screen.dart';

class ListPage extends StatefulWidget {
  ListPage({super.key, required this.themeColor});
  final String themeColor;

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  TextEditingController _searchController = TextEditingController();
  List<SmartTaskModel> ls_Model = [];

  final _taskRegisterController = Get.put(TaskRegisterController());

  SmartTaskModel _taskModel = SmartTaskModel();
  // String lid = '';
  String keyword = '';
  String selectedValue = "all";

  void read() async {
    final data = await _taskRegisterController.getTask();
    setState(() {
      ls_Model = data;

      print(ls_Model.length);
    });
  }

  void initState() {
    super.initState();
    setState(() {
      _taskRegisterController.createService();
      read();
    });
  }

  Future<void> _getUser() async {
    final data = await _taskRegisterController.getsearchTitle(keyword);
    setState(() {
      ls_Model = data;
    });
  }

  void clearText() {
    _searchController.clear();
    keyword = '';
  }

  Future<void> _sortUser(String val) async {
    if (val == 'all') {
      read();
      clearText();
    } else if (val == 'true') {
      final data = await _taskRegisterController.getCompleted();
      setState(() {
        ls_Model = data;
      });
    } else if (val == 'false') {
      final data = await _taskRegisterController.getPending();
      setState(() {
        ls_Model = data;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('List')),
      body: Column(
        children: [
          SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: TextField(
                    controller: _searchController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      hintText: 'Search By Title',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    onChanged: (value) {
                      keyword = value;
                      _getUser();
                    },
                  ),
                ),
              ),
              IconButton(
                onPressed: () {
                  _showSortBottomSheet(context);
                },
                icon: Icon(Icons.tune, color: Colors.black),
              ),
            ],
          ),
          SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: ls_Model.length,

              itemBuilder: (context, index) {
                final model = ls_Model[index];
                return Opacity(
                  opacity: model.is_completed == 'true' ? 0.5 : 1.0,
                  child: Card(
                    margin: EdgeInsets.all(
                      10,
                    ), // Add some margin around the card
                    elevation: 4, // Add a shadow effect
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Title: ${model.title.toString()} ',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text('Description: ${model.description.toString()} '),
                          SizedBox(height: 8),
                          Text('DueDate: ${model.due_date.toString()} '),
                          SizedBox(height: 10),
                          Text('Priority: ${model.priority.toString()} '),
                          SizedBox(height: 10),
                          Text('Category: ${model.category.toString()} '),
                          SizedBox(height: 10),
                          SizedBox(height: 10),

                          model.is_completed == 'true'
                              ? Text(
                                  "Task Completed",
                                  style: TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                  ),
                                )
                              : ElevatedButton(
                                  onPressed: () async {
                                    await _taskRegisterController.markCompleted(
                                      model.id.toString(),
                                    );
                                    read(); // refresh list
                                  },
                                  child: Text("Complete"),
                                ),
                          // Row(
                          //   children: [
                          //     ElevatedButton(
                          //       onPressed: () async {
                          //         await Navigator.push(
                          //           context,
                          //           MaterialPageRoute(
                          //             builder: (_) => TransactionPage(
                          //               model.id.toString(),
                          //             ), // pass loanId
                          //           ),
                          //         ).whenComplete(read);

                          //         // if (result == 'ADD') {
                          //         //   read(); // 🔥 refresh list
                          //         // }
                          //       },
                          //       child: Text('ADD', selectionColor: Colors.amber),
                          //     ),
                          //     SizedBox(width: 10),
                          //     ElevatedButton(
                          //       onPressed: () async {
                          //         await Navigator.push(
                          //           context,
                          //           MaterialPageRoute(
                          //             builder: (_) => TrackPersonLoanPage(
                          //               model.id.toString(),
                          //             ), // pass loanId
                          //           ),
                          //         );

                          //         // if (result == 'ADD') {
                          //         //   read(); // 🔥 refresh list
                          //         // }
                          //       },
                          //       child: Text('Track', selectionColor: Colors.amber),
                          //     ),
                          //   ],
                          // ),

                          // Text('TO: ${model.toAddress.toString()} '),

                          // Text(
                          //   model.location.toString(),
                          //   style: TextStyle(fontSize: 18, color: Colors.green),

                          // ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MyHomePage()),
          ).whenComplete(read);
        },
      ),
    );
    // This trailing comma makes auto-formatting nicer for build methods.
  }

  void _showSortBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Sort",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              SizedBox(height: 20),

              RadioListTile(
                value: "all",
                groupValue: selectedValue,
                title: Text("All"),
                onChanged: (value) async {
                  setState(() {
                    selectedValue = value!;
                  });
                  Navigator.pop(context);
                  await _sortUser(selectedValue);
                },
              ),

              RadioListTile(
                value: "true",
                groupValue: selectedValue,
                title: Text("Completed"),
                onChanged: (value) async {
                  setState(() {
                    selectedValue = value!;
                  });
                  Navigator.pop(context);
                  await _sortUser(selectedValue);
                },
              ),

              RadioListTile(
                value: "false",
                groupValue: selectedValue,
                title: Text("Pending"),
                onChanged: (value) async {
                  setState(() {
                    selectedValue = value!;
                  });
                  Navigator.pop(context);
                  await _sortUser(selectedValue);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
