import 'package:flutter/material.dart';
import '../model/food_model.dart';

class FilipinoFoodsScreen extends StatelessWidget {
  final Function(String name, int calories) onAddFood;

  FilipinoFoodsScreen({required this.onAddFood});

  final List<FoodModel> foods = [
    FoodModel(
        name: "Chicken Adobo",
        calories: 450,
        imageUrl:
            "assets/foods/adobo.jpg",
        recipe: "1. Marinate chicken with soy sauce, vinegar, garlic.\n2. Cook until tender.\n3. Serve hot."),
    FoodModel(
        name: "Sinigang Baboy",
        calories: 390,
        imageUrl:
            "assets/foods/sinigang.jpg",
        recipe: "1. Boil pork with tamarind.\n2. Add vegetables.\n3. Season with salt and fish sauce."),
    FoodModel(
        name: "Pork Menudo",
        calories: 520,
        imageUrl:
            "assets/foods/menudo.jpg",
        recipe: "1. Sauté garlic, onion, tomato.\n2. Add pork, liver, vegetables.\n3. Simmer with tomato sauce."),
    FoodModel(
        name: "Tinola",
        calories: 280,
        imageUrl:
            "assets/foods/tinola.jpg",
        recipe: "1. Boil chicken with ginger.\n2. Add papaya and leaves.\n3. Season with fish sauce."),
    FoodModel(
        name: "Beef Caldereta",
        calories: 610,
        imageUrl:
            "assets/foods/caldereta.jpg",
        recipe: "1. Sauté beef with onion and garlic.\n2. Add tomato sauce, liver spread, and vegetables.\n3. Simmer until tender."),
    FoodModel(
        name: "Pancit Canton",
        calories: 330,
        imageUrl:
            "assets/foods/pansit.jpg",
        recipe: "1. Sauté garlic, onion, pork, shrimp.\n2. Add vegetables and soy sauce.\n3. Stir-fry with noodles."),
    FoodModel(
        name: "Halo-Halo",
        calories: 420,
        imageUrl:
            "assets/foods/halohalo.jpg",
        recipe: "1. Layer crushed ice, sweet beans, fruits.\n2. Add leche flan and ube.\n3. Top with evaporated milk."),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: Text("Filipino Foods"),
        backgroundColor: Colors.deepPurpleAccent,
        foregroundColor: Colors.white,
      ),
      body: GridView.builder(
        padding: EdgeInsets.all(12),
        itemCount: foods.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemBuilder: (context, index) {
          final f = foods[index];
          return GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text(f.name),
                  content: SingleChildScrollView(
                    child: Column(
                      children: [
                        Image.asset(
                          f.imageUrl,
                          height: 150,
                          fit: BoxFit.cover,
                        ),
                        SizedBox(height: 8),
                        Text("Calories: ${f.calories} kcal",
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        SizedBox(height: 8),
                        Text(f.recipe),
                      ],
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text("Close"),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        onAddFood(f.name, f.calories);
                        Navigator.pop(context);
                      },
                      child: Text("Add"),
                    ),
                  ],
                ),
              );
            },
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepPurple.withOpacity(0.1),
                    blurRadius: 6,
                    offset: Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.vertical(top: Radius.circular(16)),
                      child: Image.asset(
                        f.imageUrl,
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(f.name,
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.deepPurple)),
                        Text("${f.calories} kcal",
                            style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}