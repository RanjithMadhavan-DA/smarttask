import 'dart:convert';

import 'package:smarttask/models/user_model.dart';

import '../screens/login.dart';
import '../screens/list_task.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_services.dart';
import 'package:get/get.dart';
import '../controller/user_controller.dart';
import 'package:uuid/uuid.dart';
import '../controller/theme_controller.dart';

class SignUpPage extends StatefulWidget {
  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  TextEditingController _idcontroller = TextEditingController();
  TextEditingController _namecontroller = TextEditingController();
  TextEditingController _passwordcontroller = TextEditingController();

  final _authService = Get.put(AuthService());
  final _userController = Get.put(UserController());
  final ThemeController themeController = Get.find();
  bool isLoading = false;
  bool _password = false;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String initialColor = 'White';
  List<String> colorList = ['White', 'Blue', 'Red', 'Green', 'Orange', 'Pink'];

  // goToHome(BuildContext context) {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(builder: (context) => ListPage()),
  //   );
  // }

  void initState() {
    super.initState();
    _userController.createService();
  }

  func_set(String firebaseUid) async {
    UserModel _userModel = UserModel();

    _userModel.id = firebaseUid;
    _userModel.username = _namecontroller.text;
    _userModel.password = _passwordcontroller.text;
    _userModel.theme = initialColor;

    await _userController.insertService(_userModel);
    String jsonData = jsonEncode(_userModel);
    print(jsonData);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text('Sign Up'),
      ),
      body: Center(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              TextFormField(
                controller: _namecontroller,
                decoration: InputDecoration(labelText: 'email'),
              ),
              SizedBox(height: 10),
              TextFormField(
                obscureText: _password,
                controller: _passwordcontroller,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter correct password';
                  }
                  return null;
                },
                decoration: InputDecoration(
                  labelText: 'Password',
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        _password = !_password;
                      });
                    },
                    icon: Icon(
                      _password ? Icons.visibility : Icons.visibility_off,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),
              SizedBox(height: 12),
              colorList.isEmpty
                  ? CircularProgressIndicator()
                  : DropdownButton<String>(
                      value: initialColor,
                      icon: Icon(Icons.keyboard_arrow_down),
                      items: colorList.map<DropdownMenuItem<String>>((
                        String value,
                      ) {
                        return DropdownMenuItem(
                          value: value,
                          child: Text(value),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          initialColor = newValue!;
                        });
                      },
                    ),
              SizedBox(height: 12),
              isLoading
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: () async {
                        final user = await _authService.signUp(
                          _namecontroller.text,
                          _passwordcontroller.text,
                        );

                        if (user != null) {
                          await func_set(user.uid);
                          themeController.changeTheme(initialColor);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Account created Successful"),
                              backgroundColor: Colors.green,
                            ),
                          );
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  ListPage(themeColor: initialColor),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(" failed"),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                      child: Text('Signup'),
                    ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginPage()),
                  );
                },
                child: Text('Already  Registered'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
