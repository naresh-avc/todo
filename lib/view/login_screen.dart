import 'package:flutter/material.dart';
import 'package:todo/service/login_service.dart';
import 'package:todo/view/todo_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  LoginService loginService = LoginService();
  bool ishide = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: ,
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            spacing: 30,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text('Welcome.......', style: TextStyle(fontSize: 30)),
              ),

              TextField(
                controller: txtUser,
                decoration: InputDecoration(
                  hintText: 'Email',
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
              TextField(
                controller: txtPass,
                obscureText: !ishide,
                decoration: InputDecoration(
                  hintText: 'Password',
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() {
                        ishide =!ishide;
                      });
                    },
                    icon: Icon(
                      ishide ? Icons.visibility : Icons.visibility_off,
                    ),
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  loginService.login();
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (context) => TodoScreen()));
                },
                child: Text(
                  'Login',
                  style: TextStyle(color: Colors.black, fontSize: 18),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
