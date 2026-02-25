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
            "https://gypsyplate.com/wp-content/uploads/2025/08/chicken-adobo_square.jpg",
        recipe: "1. Marinate chicken with soy sauce, vinegar, garlic.\n2. Cook until tender.\n3. Serve hot."),
    FoodModel(
        name: "Sinigang Baboy",
        calories: 390,
        imageUrl:
            "https://images.yummy.ph/yummy/uploads/2017/09/pork-sinigang-mangga-1.jpg",
        recipe: "1. Boil pork with tamarind.\n2. Add vegetables.\n3. Season with salt and fish sauce."),
    FoodModel(
        name: "Pork Menudo",
        calories: 520,
        imageUrl:
            "https://images.yummy.ph/yummy/uploads/2022/10/menudorecipewithliverhotdog.jpg",
        recipe: "1. Sauté garlic, onion, tomato.\n2. Add pork, liver, vegetables.\n3. Simmer with tomato sauce."),
    FoodModel(
        name: "Tinola",
        calories: 280,
        imageUrl:
            "https://images.yummy.ph/yummy/uploads/2023/03/KNR_0035.jpg",
        recipe: "1. Boil chicken with ginger.\n2. Add papaya and leaves.\n3. Season with fish sauce."),
    FoodModel(
        name: "Beef Caldereta",
        calories: 610,
        imageUrl:
            "https://www.kawalingpinoy.com/wp-content/uploads/2019/04/spicy-beef-caldereta-2.jpg",
        recipe: "1. Sauté beef with onion and garlic.\n2. Add tomato sauce, liver spread, and vegetables.\n3. Simmer until tender."),
    FoodModel(
        name: "Pancit Canton",
        calories: 330,
        imageUrl:
            "https://www.foxyfolksy.com/wp-content/uploads/2019/02/pancit-canton-640.jpg",
        recipe: "1. Sauté garlic, onion, pork, shrimp.\n2. Add vegetables and soy sauce.\n3. Stir-fry with noodles."),
    FoodModel(
        name: "Halo-Halo",
        calories: 420,
        imageUrl:
            "https://assets.bonappetit.com/photos/60e46c6701084801b06de2a3/1:1/w_2560%2Cc_limit/Halo-Halo-Recipe-2021.jpg",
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
        elevation: 0,
      ),
      body: GridView.builder(
  padding: EdgeInsets.all(12),
  itemCount: foods.length,
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 2, // 2 columns
    childAspectRatio: 0.75, // adjust for image + text
    crossAxisSpacing: 12,
    mainAxisSpacing: 12,
  ),
  itemBuilder: (context, index) {
    final f = foods[index];
    return GestureDetector(
      onTap: () {
        // show recipe dialog or navigate to recipe screen
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: Text(f.name),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.network(f.imageUrl),
                SizedBox(height: 8),
                Text("Calories: ${f.calories} kcal"),
                SizedBox(height: 8),
                Text(f.recipe),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Close"),
              ),
              TextButton(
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
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
                child: Image.network(f.imageUrl, fit: BoxFit.cover),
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
                          color: Colors.deepPurple[800])),
                  SizedBox(height: 4),
                  Text("${f.calories} kcal",
                      style: TextStyle(color: Colors.grey[600])),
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
