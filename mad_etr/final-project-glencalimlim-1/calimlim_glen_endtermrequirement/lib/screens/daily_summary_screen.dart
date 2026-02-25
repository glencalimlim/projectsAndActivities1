
import 'package:calimlim_glen_endtermrequirement/helper/db_helper.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';


class DailySummaryScreen extends StatefulWidget {
  final int userId;
  const DailySummaryScreen({super.key, required this.userId});

  @override
  State<DailySummaryScreen> createState() => _DailySummaryScreenState();
}

class _DailySummaryScreenState extends State<DailySummaryScreen> {
  final db = DBHelper();
  late String todayStr;
  int totalCalories = 0;
  int mealsCount = 0;
  List<Map<String, dynamic>> todaysFoods = [];

  @override
  void initState() {
    super.initState();
    todayStr = DateFormat('yyyy-MM-dd').format(DateTime.now());
    _loadDailySummary();
  }

  Future<void> _loadDailySummary() async {
    final foods = await db.getFoodsByUserAndDate(widget.userId, todayStr);
    final total = await db.getConsumedCaloriesForDate(widget.userId, todayStr);

    setState(() {
      todaysFoods = foods;
      totalCalories = total; // Already int
      mealsCount = foods.length; // int
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daily Summary"),
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
      ),
      body:  Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 118, 74, 200),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Today's Summary",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "Total Meals: $mealsCount",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "Total Calories: $totalCalories kcal",
                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 24),
              Expanded(
                child: todaysFoods.isEmpty
                    ? Center(child: Text("No meals added today"))
                    : ListView.builder(
                        itemCount: todaysFoods.length,
                        itemBuilder: (context, index) {
                          final f = todaysFoods[index];
                          return Card(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            color: Colors.deepPurple[50],
                            margin: EdgeInsets.symmetric(vertical: 6),
                            child: ListTile(
                              title: Text(f['name'] ?? '',
                                  style: TextStyle(fontWeight: FontWeight.bold,color: Colors.deepPurple)),
                              subtitle: Text("${f['calories'] ?? 0} kcal",style: TextStyle(color: Colors.deepPurple),),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      );
  }
}
