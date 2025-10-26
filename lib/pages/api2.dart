 import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Api2Page extends StatefulWidget {
  const Api2Page({super.key});

  @override
  State<Api2Page> createState() => _Api2PageState();
}

class _Api2PageState extends State<Api2Page> {
  Future<List<MealModel>> getMeals() async {
    var response = await http.get(
      Uri.https('www.themealdb.com', '/api/json/v1/1/search.php', {'s': ''}),
    );

    if (response.statusCode == 200) {
      var jsonData = jsonDecode(response.body);
      var mealsData = jsonData['meals'];
      List<MealModel> meals = [];

      for (var i in mealsData) {
        MealModel meal = MealModel(
          idMeal: i["idMeal"],
          strMeal: i["strMeal"],
          strCategory: i["strCategory"],
          strArea: i["strArea"],
          strInstructions: i["strInstructions"],
          strMealThumb: i["strMealThumb"],
          strSource: i["strSource"],
          strYoutube: i["strYoutube"],
        );
        meals.add(meal);
      }
      return meals;
    } else {
      throw Exception("Failed to load data");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("🍽️ Meal Recipes"),
        backgroundColor: Colors.deepOrangeAccent,
        centerTitle: true,
      ),
      body: FutureBuilder<List<MealModel>>(
        future: getMeals(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No meals found"));
          } else {
            final meals = snapshot.data!;
            return ListView.builder(
              itemCount: meals.length,
              itemBuilder: (context, index) {
                final meal = meals[index];
                return Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Card(
                    elevation: 8,
                    shadowColor: Colors.orangeAccent.withOpacity(0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // 🍔 Meal Image
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                          child: Image.network(
                            meal.strMealThumb,
                            height: 220,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        // 📝 Meal Info
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                meal.strMeal,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.deepOrange,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Category: ${meal.strCategory}",
                                    style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500),
                                  ),
                                  Text(
                                    "Area: ${meal.strArea}",
                                    style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                meal.strInstructions.length > 120
                                    ? "${meal.strInstructions.substring(0, 120)}..."
                                    : meal.strInstructions,
                                style: const TextStyle(fontSize: 14),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.deepOrange,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (context) => AlertDialog(
                                          title: Text(meal.strMeal),
                                          content: SingleChildScrollView(
                                            child: Column(
                                              children: [
                                                Image.network(
                                                    meal.strMealThumb),
                                                const SizedBox(height: 8),
                                                Text(meal.strInstructions),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                    icon: const Icon(Icons.menu_book),
                                    label: const Text("Read More"),
                                  ),
                                  if (meal.strYoutube != null &&
                                      meal.strYoutube != "")
                                    IconButton(
                                      icon: const Icon(
                                        Icons.play_circle_fill,
                                        color: Colors.redAccent,
                                        size: 32,
                                      ),
                                      onPressed: () {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                                "YouTube: ${meal.strYoutube}"),
                                          ),
                                        );
                                      },
                                    ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}

class MealModel {
  var idMeal;
  var strMeal;
  var strCategory;
  var strArea;
  var strInstructions;
  var strMealThumb;
  var strYoutube;
  var strSource;

  MealModel({
    this.idMeal,
    this.strMeal,
    this.strCategory,
    this.strArea,
    this.strInstructions,
    this.strMealThumb,
    this.strYoutube,
    this.strSource,
  });
}
