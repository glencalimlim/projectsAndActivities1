import 'package:flutter/material.dart';
import 'package:sample_etr/db/db_helper.dart';
import 'package:sample_etr/screens/homeScreen.dart';
import 'package:sample_etr/screens/registration.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  var email = TextEditingController();
  var password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Log In'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: email,
              decoration: InputDecoration(
                label: Text('Email'),
                border: OutlineInputBorder()
              ),
            ),SizedBox(height: 10,),
            TextField(
              controller: password,
              decoration: InputDecoration(
                label: Text('Password'),
                border: OutlineInputBorder()
              ),
            ),
            SizedBox(height: 10,),
            ElevatedButton(
              onPressed: loginBtn,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                minimumSize: Size(300,40),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(1),
                ),
              ),
               child: Text('Log In')),
               Row(
                mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   Text("Don't have Account"),
                   TextButton(onPressed: (){
                    Navigator.of(context).push(MaterialPageRoute(builder: (_)=> register()));
                   }, child: Text("Sign Up"),),
                 ],
               ),
          ],
        ),
      ),
    );
  }

  void loginBtn() async {
    if(email.text.isEmpty || password.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Enter email and password')));
      return;
  }
   var user = await DBHelper().getUser(email.text, password.text);
    if (user != null) {
      Navigator.of(context).push(MaterialPageRoute(builder: (_)=>Homescreen()));
      
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Invalid credentials')));
    }
  }
}