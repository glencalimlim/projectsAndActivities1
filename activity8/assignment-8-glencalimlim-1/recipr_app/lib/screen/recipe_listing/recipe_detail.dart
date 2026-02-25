import 'package:flutter/material.dart';
import 'package:recipr_app/model/recipe.dart';

class RecipeDetailScreen extends StatelessWidget {
  final Recipe recipe;

  const RecipeDetailScreen({super.key, required this.recipe});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text(recipe.name),
          foregroundColor: Colors.white,
          backgroundColor: Colors.red,
          centerTitle: true,
        ),
        body: Column(
          children: [
            Image.network(
              recipe.imageUrl!,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
             TabBar(
              labelColor: Colors.blue,
              unselectedLabelColor: Colors.grey,
              indicatorColor: Colors.blue,
              tabs: [
                Tab(
                  icon: Icon(Icons.restaurant_menu),
                  text: "Ingredients",
                ),
                Tab(
                  icon: Icon(Icons.list_alt),
                  text: "Steps",
                ),
              ],
            ),
            Expanded(
              child: TabBarView(
                children: [
                  ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: recipe.ingredients.length,
                    itemBuilder: (context, index) {
                      return Card(
                        elevation: 1,
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Text(recipe.ingredients[index]),
                        ),
                      );
                    },
                  ),
                  ListView.builder(
                    padding: const EdgeInsets.all(8),
                    itemCount: recipe.steps.length,
                    itemBuilder: (context, index) {
                      return Card(
                        elevation: 1,
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Text(
                            "${index + 1}. ${recipe.steps[index]}",
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
