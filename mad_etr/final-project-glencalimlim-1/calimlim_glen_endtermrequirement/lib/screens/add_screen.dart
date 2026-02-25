import 'package:calimlim_glen_endtermrequirement/helper/db_helper.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';


class AddFoodScreen extends StatefulWidget {
  final int userId;
  const AddFoodScreen({super.key, required this.userId});

  @override
  State<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends State<AddFoodScreen> {
  final _nameCtrl = TextEditingController();
  final _calCtrl = TextEditingController();
  final db = DBHelper();

  String _mealType = 'Breakfast'; // ✅ DEFAULT

  void _save() async {
    final name = _nameCtrl.text.trim();
    final cal = int.tryParse(_calCtrl.text.trim()) ?? 0;

    if (name.isEmpty || cal <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Enter valid name and calories'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

    await db.insertFood({
      'user_id': widget.userId,
      'name': name,
      'calories': cal,
      'meal_type': _mealType, // ✅ ADDED
      'date': today,
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Food added'),
        backgroundColor: Colors.green,
      ),
    );

    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text('Add Food'),
        foregroundColor: Colors.white,
        backgroundColor: Colors.deepPurpleAccent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepPurple.withOpacity(0.1),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // ✅ MEAL TYPE DROPDOWN
                  DropdownButtonFormField<String>(
                    value: _mealType,
                    items: ['Breakfast', 'Lunch', 'Snacks', 'Dinner']
                        .map(
                          (meal) => DropdownMenuItem(
                            value: meal,
                            child: Text(meal),
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        _mealType = value!;
                      });
                    },
                    decoration: InputDecoration(
                      labelText: 'Meal Type',
                      filled: true,
                      fillColor: Colors.deepPurple[50],
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  SizedBox(height: 12),

                  TextField(
                    controller: _nameCtrl,
                    decoration: InputDecoration(
                      labelText: 'Food Name',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.deepPurple[50],
                    ),
                  ),

                  SizedBox(height: 12),

                  TextField(
                    controller: _calCtrl,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: 'Calories (kcal)',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.deepPurple[50],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _save,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                ),
                child: Text(
                  'Save',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
