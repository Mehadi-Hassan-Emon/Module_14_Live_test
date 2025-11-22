
import 'dart:convert';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'model.dart';
import 'recipe.dart';


class Display extends StatefulWidget {
  @override
  State<Display> createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<Display> {
  List<Recipe> recipes = [];

  @override
  void initState() {
    super.initState();
    loadRecipes();
  }

  Future<void> loadRecipes() async {
    final jsonString =
    await DefaultAssetBundle.of(context).loadString('assets/recipes.json');

    final List decoded = jsonDecode(jsonString);

    setState(() {
      recipes = decoded.map((item) => Recipe.fromJson(item)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(title: const Text("Food Recipes")),
        body: recipes.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
            itemCount: recipes.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(recipes[index].title),
                subtitle: Text("${recipes[index].calories} calories"),
                leading: CircleAvatar(
                  child: Text(recipes[index].id.toString()),
                ),
              );
            },
            ),
        );
    }
}

