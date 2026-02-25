import 'package:calimlim_glen_endtermrequirement/helper/db_helper.dart';
import 'package:calimlim_glen_endtermrequirement/screens/login_screen.dart';
import 'package:flutter/material.dart';

class register extends StatefulWidget {
  const register({super.key});

  @override
  State<register> createState() => _registerState();
}

class _registerState extends State<register> {
  final username = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final height = TextEditingController();
  final weight = TextEditingController();
  final age = TextEditingController();
  final gender = TextEditingController();

  bool isSee = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Column(
            children: [
              Text(
                "MYTAIN APP",
                style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple),
              ),
              SizedBox(height: 30),

              // Username
              _buildTextField(username, 'Username', Icons.person),

              SizedBox(height: 16),
              // Email
              _buildTextField(email, 'Email', Icons.email),

              SizedBox(height: 16),
              // Password
              TextField(
                controller: password,
                obscureText: isSee,
                decoration: InputDecoration(
                  labelText: 'Password',
                  prefixIcon: Icon(Icons.lock, color: Colors.deepPurple),
                  suffixIcon: IconButton(
                    icon: isSee
                        ? Icon(Icons.visibility, color: Colors.deepPurple)
                        : Icon(Icons.visibility_off, color: Colors.deepPurple),
                    onPressed: () {
                      setState(() {
                        isSee = !isSee;
                      });
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              SizedBox(height: 16),
              // Height
              _buildTextField(height, 'Height (cm)', Icons.height,
                  keyboardType: TextInputType.number),
              SizedBox(height: 16),
              // Weight
              _buildTextField(weight, 'Weight (kg)', Icons.monitor_weight,
                  keyboardType: TextInputType.number),
              SizedBox(height: 16),
              // Age
              _buildTextField(age, 'Age', Icons.cake,
                  keyboardType: TextInputType.number),
              SizedBox(height: 16),
              // Gender
              _buildTextField(gender, 'Gender', Icons.male),

              SizedBox(height: 24),
              // Sign Up button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: registerBtn,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                  ),
                  child: Text(
                    'Sign Up',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: Colors.white),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Do you have an account?",
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (_) => LoginScreen()),
                      );
                    },
                    child: Text(
                      "Log In",
                      style: TextStyle(
                          color: Colors.deepPurple,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label,
      IconData icon,
      {TextInputType keyboardType = TextInputType.text}) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.deepPurple),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  void registerBtn() async {
    if (username.text.isEmpty ||
        email.text.isEmpty ||
        password.text.isEmpty ||
        height.text.isEmpty ||
        weight.text.isEmpty ||
        age.text.isEmpty ||
        gender.text.isEmpty) {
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
        'height': height.text.trim(),
        'weight': weight.text.trim(),
        'age': age.text.trim(),
        'gender': gender.text.trim(),
      });

      if (id > 0) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Registration successful')));
        await Future.delayed(Duration(seconds: 1));
        Navigator.pop(context);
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
