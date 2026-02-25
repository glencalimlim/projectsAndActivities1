import 'package:calimlim_glen_endtermrequirement/helper/db_helper.dart';
import 'package:calimlim_glen_endtermrequirement/screens/add_screen.dart';
import 'package:calimlim_glen_endtermrequirement/screens/daily_summary_screen.dart';
import 'package:calimlim_glen_endtermrequirement/screens/filipino_food_screen.dart';
import 'package:calimlim_glen_endtermrequirement/screens/login_screen.dart';
import 'package:calimlim_glen_endtermrequirement/screens/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';


class Homescreen extends StatefulWidget {
  const Homescreen({super.key, required this.user});
  //user here
  final Map<String, dynamic> user;

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {

  //declare current user here
  late Map<String, dynamic> currentUser;
  int dailyNeed = 0;
  int consumed = 0;
  int remaining = 0;
  List<Map<String, dynamic>> todaysFoods = [];
  late String todayStr;
  final db = DBHelper();

  @override
  void initState() {
    super.initState();
    currentUser = Map<String, dynamic>.from(widget.user);
    todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
    _calculateDailyNeed();
    _refreshFoods();
  }
    //calculate Daily need
  void _calculateDailyNeed() {
    int weight = int.tryParse(currentUser['weight']?.toString() ?? '') ?? 0;
    int height = int.tryParse(currentUser['height']?.toString() ?? '') ?? 0;
    int age = int.tryParse(currentUser['age']?.toString() ?? '') ?? 0;
    String gender = (currentUser['gender'] ?? '').toString().toLowerCase();
    double bmr = 0;

    if (gender.startsWith('m')) {
      bmr = 66 + (13.7 * weight) + (5 * height) - (6.8 * age);
    } else {
      bmr = 655 + (9.6 * weight) + (1.8 * height) - (4.7 * age);
    }
  //to get the daily need
    double activityFactor = 1.2;
    setState(() {
      dailyNeed = (bmr * activityFactor).round();
    });
  }

  //refresh when updating profile
  Future<void> _refreshFoods() async {
    final userId = currentUser['id'] as int;
    final list = await db.getFoodsByUserAndDate(userId, todayStr);
    final sum = await db.getConsumedCaloriesForDate(userId, todayStr);
    setState(() {
      todaysFoods = list;
      consumed = sum;
      remaining = dailyNeed - consumed;
      if (remaining < 0) remaining = 0;
    });
  }

  Future<void> _onAddFoodReturned(bool added) async {
    if (added == true) {
      await _refreshFoods();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final res = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => AddFoodScreen(userId: currentUser['id']),
            ),
          );
          await _onAddFoodReturned(res == true);
        },
        backgroundColor: Colors.deepPurple,
        
        child: Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      drawer: _drawer(),
      appBar: AppBar(
        title: Text('Home'),
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _dailyCalorieCard(),
            SizedBox(height: 24),
            _calorieOverview(),
            SizedBox(height: 24),
            Expanded(child: _todaysFoodList()),
          ],
        ),
      ),
    );
  }

//drawer
  Widget _drawer() {
  return Drawer(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          children: [
            SizedBox(height: 20),
            Image.asset("assets/images/mytain.png",height: 180),
            SizedBox(height: 1),
            Text(
              "Hi, ${currentUser['username']}!",
              style: TextStyle(fontSize: 20, color: Colors.grey[700]),
            ),
            SizedBox(height: 30),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple[50],
                        foregroundColor: Colors.deepPurpleAccent,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12))),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => FilipinoFoodsScreen(
                            onAddFood: (name, calories) async {
                              String today =
                                  DateFormat('yyyy-MM-dd').format(DateTime.now());
                              await db.insertFood({
                                'user_id': currentUser['id'],
                                'name': name,
                                'calories': calories,
                                'date': today,
                              });
                              _refreshFoods();
                            },
                          ),
                        ),
                      );
                    },
                    child: Text("FOOD"),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple[50],
                        foregroundColor: Colors.deepPurpleAccent,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12))),
                    onPressed: () async {
                      final updatedUser = await Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) =>
                                ProfileScreen(user: currentUser)),
                      );
                      if (updatedUser != null) {
                        setState(() {
                          currentUser =
                              Map<String, dynamic>.from(updatedUser);
                        });
                        _calculateDailyNeed();
                        _refreshFoods();
                      }
                    },
                    child: Text("PROFILE"),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple[50],
                        foregroundColor: Colors.deepPurpleAccent,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12))),
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              DailySummaryScreen(userId: currentUser['id']),
                        ),
                      );
                    },
                    child: Text("DAILY SUMMARY"),
                  ),
                ),
              ],
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(12.0),
          child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                side: BorderSide(color: Colors.deepPurple),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              onPressed: () {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => LoginScreen()),
                  (route) => false,
                );
              },
              child: Text(
                "Log Out",
                style: TextStyle(color: Colors.deepPurple),
              )),
        ),
      ],
    ),
  );
}

   
    //daily calorie card
  Widget _dailyCalorieCard() {
    return Container(
      height: 100,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 202, 173, 255),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
              color: Colors.deepPurple.withOpacity(0.9),
              blurRadius: 8,
              offset: Offset(0, 4))
        ],
      ),
      padding: EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Daily Calorie Need',
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.white)),
          SizedBox(height: 8),
          Text('$dailyNeed kcal',
              style: TextStyle(
                  fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
        ],
      ),
    );
  }
  
  //overiew of calorie
  Widget _calorieOverview() {
    //progress 0 or updated progress
  double progress = dailyNeed == 0 ? 0 : (remaining / dailyNeed).clamp(0.0, 1.0);

  return Container(
    padding: EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Colors.deepPurple[50],
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
            color: Colors.deepPurple.withOpacity(0.9),
            blurRadius: 8,
            offset: Offset(0, 4))
      ],
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        // Chart
        SizedBox(
          height: 120,
          width: 120,
          child: Stack(
            alignment: Alignment.center,
            children: [
              CircularProgressIndicator(
                value: progress,
                strokeWidth: 12,
                backgroundColor: Colors.grey[300],
                color: Colors.orangeAccent,
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$remaining',
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurpleAccent),
                  ),
                  Text(
                    'Remaining',
                    style: TextStyle(color: Colors.deepPurpleAccent),
                  ),
                ],
              ),
            ],
          ),
        ),
        // Consumed Box
        Container(
          height: 80,
          width: 100,
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 202, 173, 255),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Consumed',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.white)),
              SizedBox(height: 6),
              Text('$consumed kcal',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.white)),
            ],
          ),
        ),
      ],
    ),
  );
}

//list of the added foods for that day
  Widget _todaysFoodList() {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.9),
          blurRadius: 8,
          offset: Offset(0, 4),
        )
      ],
    ),
    child: todaysFoods.isEmpty
        ? Center(
            child: Text('No foods added today',
                style: TextStyle(color: Colors.grey[600], fontSize: 16)))
        : ListView.builder(
            itemCount: todaysFoods.length,
            itemBuilder: (context, index) {
              final f = todaysFoods[index];
              final nameController = TextEditingController(text: f['name']);
              final calController =
                  TextEditingController(text: f['calories'].toString());

              return Card(
                child: ListTile(
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  tileColor: const Color.fromARGB(255, 189, 154, 255),
                  title: Text(f['name'] ?? '',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16,color: Colors.white)),
                  subtitle: Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [
    Text(
      '${f['calories'] ?? 0} kcal',
      style: TextStyle(fontSize: 14, color: Colors.white),
    ),
    SizedBox(height: 2),
    Text(
      f['meal_type'] ?? 'Unknown',
      style: TextStyle(
        fontSize: 12,
        fontStyle: FontStyle.italic,
        color: Colors.white70,
      ),
    ),
  ],
),
                  trailing: IconButton(
  icon: Icon(Icons.delete, color: Colors.redAccent),
  onPressed: () {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Confirm Delete'),
        content: Text(
          'Are you sure you want to delete "${f['name']}"?',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); 
            },
            child: Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
            ),
            onPressed: () async {
              await db.deleteFood(f['id']);
              Navigator.pop(context); 
              _refreshFoods();
            },
            child: Text(
              'Delete',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  },
),

                  onTap: () {
                    // Edit food dialog
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text('Edit Food'),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextField(
                              controller: nameController,
                              decoration: InputDecoration(labelText: 'Name'),
                            ),
                            SizedBox(height: 8),
                            TextField(
                              controller: calController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(labelText: 'Calories'),
                            ),
                          ],
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text('Cancel'),
                          ),
                          ElevatedButton(
                            onPressed: () async {
                              final updatedName = nameController.text.trim();
                              final updatedCalories =
                                  int.tryParse(calController.text.trim()) ?? 0;

                              if (updatedName.isNotEmpty && updatedCalories > 0) {
                                //update foods
                                await db.updateFood(f['id'], {
                                  'name': updatedName,
                                  'calories': updatedCalories,
                                });
                                _refreshFoods();
                                Navigator.pop(context);
                              }
                            },
                            child: Text('Save'),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              );
            },
          ),
  );
}
}
