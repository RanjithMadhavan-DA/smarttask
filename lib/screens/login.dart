import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_services.dart';
import '../screens/signin.dart';
import 'package:flutter/material.dart';
import '../screens/list_task.dart';
import 'package:get/get.dart';
import '../controller/user_controller.dart';
import '../screens/global.dart' as globals;
import '../controller/theme_controller.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController _namecontroller = TextEditingController();
  TextEditingController _passwordcontroller = TextEditingController();
  bool isLoading = false;
  bool _password = false;
  final _userController = Get.put(UserController());
  final _authService = Get.put(AuthService());
  final ThemeController themeController = Get.find();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  // func_read(uname, pword) async {
  //   // UserModel _userModel = UserModel();
  //   // _userController.createService();
  //   try {
  //     final user = await _userController.login(uname, pword);

  //     if (user == null) {
  //       ScaffoldMessenger.of(
  //         context,
  //       ).showSnackBar(SnackBar(content: Text("Wrong Entry Please Try again")));
  //       _namecontroller.clear();
  //       _passwordcontroller.clear();

  //       // Navigate to home
  //       return;
  //     }

  //     setState(() {
  //       globals.globalThemeColor = user.theme ?? '';
  //     });
  //     Navigator.pushReplacement(
  //       context,
  //       MaterialPageRoute(builder: (context) => ListPage()),
  //     );
  //     // }
  //   } on Exception catch (e, stack) {
  //     debugPrint('LOGIN ERROR: $e');
  //     debugPrintStack(stackTrace: stack);

  //     Get.snackbar('Error', 'Something went wrong. Please try again.');
  //     // TODO
  //   }
  //   // print(user?.username);
  //   // print(user?.password);
  // }

  // void Login() async {
  //   setState(() {
  //     isLoading = true;
  //   });
  //   try {
  //     await _auth.signInWithEmailAndPassword(
  //       email: _namecontroller.text.trim(),
  //       password: _passwordcontroller.text.trim(),
  //     );
  //     ScaffoldMessenger.of(
  //       context,
  //     ).showSnackBar(SnackBar(content: Text('Login Successful')));
  //     goToHome(context);
  //   } on FirebaseAuthException catch (e) {
  //     ScaffoldMessenger.of(
  //       context,
  //     ).showSnackBar(SnackBar(content: Text('Failed')));
  //   } finally {
  //     setState(() {
  //       isLoading = true;
  //     });
  //   }
  // }

  // goToHome(BuildContext context) {
  //   Navigator.push(
  //     context,
  //     MaterialPageRoute(builder: (context) => ListPage()),
  //   );
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text('Login '),
      ),
      body: Center(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              SizedBox(height: 5),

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
              isLoading
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: () async {
                        setState(() {
                          isLoading = true;
                        });

                        try {
                          // 1️⃣ Try Firebase Login First
                          var firebaseUser = await _authService.login(
                            _namecontroller.text.trim(),
                            _passwordcontroller.text.trim(),
                          );

                          if (firebaseUser != null) {
                            final localUser = await _userController.getUserById(
                              firebaseUser.uid,
                            );

                            if (localUser != null && localUser.theme != null) {
                              themeController.changeTheme(
                                localUser.theme!,
                              ); // 🔥 APPLY THEME
                            }
                            // Save locally after firebase success
                            await _userController.saveUserLocally(
                              firebaseUser.uid,
                              _namecontroller.text.trim(),
                              _passwordcontroller.text.trim(),
                            );

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Firebase Login Successful"),
                                backgroundColor: Colors.green,
                              ),
                            );

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ListPage(
                                  themeColor: localUser.theme.toString(),
                                ),
                              ),
                            );

                            return;
                          }

                          // 2️⃣ If Firebase fails → Try Local Login
                          final localUser = await _userController.login(
                            _namecontroller.text.trim(),
                            _passwordcontroller.text.trim(),
                          );

                          if (localUser != null) {
                            themeController.changeTheme(
                              localUser.theme ?? 'White',
                            );

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Offline Login Successful"),
                                backgroundColor: Colors.blue,
                              ),
                            );

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ListPage(
                                  themeColor: localUser.theme.toString(),
                                ),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Invalid Credentials"),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        } catch (e) {
                          print("FINAL ERROR: $e");
                        } finally {
                          setState(() {
                            isLoading = false;
                          });
                        }
                      },
                      child: Text('Login'),
                    ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignUpPage()),
                  );
                },
                child: Text('Don t have Account Register'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
