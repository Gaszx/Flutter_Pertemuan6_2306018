import 'package:flutter/material.dart';
import 'home.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  

void login() {
    if (_formKey.currentState!.validate()) {
      String username = usernameController.text;
      String password = passwordController.text;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login Berhasil! uss : $username pass :$password")),
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => HomePage(
            username: username,
          ),
        ),
      );
    } else {
      print("Form tidak valid, mohon isi dengan benar.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Form Login"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey, 
          child: Column(
            children: [
              TextFormField(
                controller: usernameController,
                decoration: InputDecoration(
                  labelText: "Username",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Username wajib di isi";
                  }
                  if (value.length <= 4) {
                    return "Username harus lebih dari 4 karakter";
                  }
                  return null;
                },
              ),
              SizedBox(height: 11),
              TextFormField(
                obscureText: true,
                controller: passwordController,
                decoration: InputDecoration(
                  labelText: "Password",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Password wajib di isi";
                  }
                  if (value.length <= 4) {
                    return "Password harus lebih dari 4 karakter";
                  }
                  return null;
                },
              ),
              SizedBox(height: 16),
              ElevatedButton(
                child: Text("Login"),
                onPressed: login, 
              ),
            ],
          ),
        ),
      ),
    );
  }
}