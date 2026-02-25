
import 'package:flutter/material.dart';
import 'package:recipr_app/data/recipes.dart';
import 'package:recipr_app/model/category.dart';
import 'package:recipr_app/screen/recipe_listing/recipe_detail.dart';


class RecipeListingScreen extends StatelessWidget {
   RecipeListingScreen({super.key, required this.category});
    final Category category;  
  @override
  Widget build(BuildContext context) {

      final categoryRecipes =
        recipes.where((r) => r.catId == category.id).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
        backgroundColor: category.color,
      ),
      body: ListView.builder(
        itemCount: categoryRecipes.length,
        itemBuilder: (BuildContext context, int index) {
          final recipe = categoryRecipes[index];
          return ListTile(
            title: Text(recipe.name),
            trailing: Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_)=> RecipeDetailScreen(recipe: recipe,)),);
            },
            );
        },
      ),
    );
  }
}