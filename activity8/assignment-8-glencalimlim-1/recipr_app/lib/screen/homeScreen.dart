import 'package:flutter/material.dart';
import 'package:recipr_app/data/categories.dart';
import 'package:recipr_app/screen/recipe_listing/recipe_listing.dart';

class Homescreen extends StatelessWidget {
   Homescreen({super.key});

    final cate = categories;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Pinoy Recipes"),
        centerTitle: true,
      ),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 3/2,
        ),

        itemCount: cate.length,
        itemBuilder: (BuildContext context, int index) {
          final category = cate[index];
          return GestureDetector(
            onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_)=> RecipeListingScreen(category: category))),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: LinearGradient(
                    colors: [
                      category.color,
                      category.color.withOpacity(0.75),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      )
                ),
                
                child: Center(child: Text(category.name))),
            ),
          );
        },
      ),
    );
  }
}