import 'package:flutter/material.dart';
import 'package:sample_etr/db/db_helper.dart';

class register extends StatefulWidget {
  const register({super.key});

  @override
  State<register> createState() => _registerState();
}

class _registerState extends State<register> {

  var email = TextEditingController();
  var password = TextEditingController();
  var username = TextEditingController();
  var height = TextEditingController();
  var weight = TextEditingController();
  var age = TextEditingController();
  var gender = TextEditingController();
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Sign Up'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            TextField(
                controller: username,
                decoration: InputDecoration(
                  label: Text('Username'),
                  border: OutlineInputBorder()
                ),
              ),SizedBox(height: 10,),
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
                  label: Text('password'),
                  border: OutlineInputBorder()
                ),
              ),SizedBox(height: 10,),
              TextField(
                controller: height,
                decoration: InputDecoration(
                  label: Text('Height'),
                  border: OutlineInputBorder()
                ),
                keyboardType: TextInputType.numberWithOptions(),
              ),SizedBox(height: 10,),
              TextField(
                controller: weight,
                decoration: InputDecoration(
                  label: Text('Weight'),
                  border: OutlineInputBorder()
                ),
                keyboardType: TextInputType.numberWithOptions(),
              ),SizedBox(height: 10,),
              TextField(
                controller: age,
                decoration: InputDecoration(
                  label: Text('Age'),
                  border: OutlineInputBorder()
                ),
                keyboardType: TextInputType.numberWithOptions(),
              ),SizedBox(height: 10,),
              TextField(
                controller: gender,
                decoration: InputDecoration(
                  label: Text('Gender'),
                  border: OutlineInputBorder()
                ),
              ),SizedBox(height: 10,),
               ElevatedButton(
                onPressed: registerBtn,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  minimumSize: Size(300,40),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(1),
                  ),
                ),
                 child: Text('Sign Up')),
          ],
        ),
      ),
    );
  }

  void registerBtn() async {
  if (username.text.isEmpty || email.text.isEmpty || password.text.isEmpty || height.text.isEmpty || weight.text.isEmpty || age.text.isEmpty || gender.text.isEmpty) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Please fill all fields')));
    return;
  }

  bool exists = await DBHelper().emailExists(email.text);
  if (exists) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Email already exists')));
    return;
  }

  try {
    int id = await DBHelper().insertUser({
      'username': username.text.trim(),
      'email': email.text.trim(),
      'password': password.text.trim(),
      'height' : height.text.trim(),
      'weight' : weight.text.trim(),
      'age' : age.text.trim(),
      'gender' : gender.text.trim(),
    });

    if (id > 0) {
      // Registration successful
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Registration successful')));
      await Future.delayed(Duration(seconds: 1)); // small delay to show snackbar
      Navigator.pop(context); // go back to login
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Registration failed')));
    }
  } catch (e) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Error: $e')));        
  }
}
}
