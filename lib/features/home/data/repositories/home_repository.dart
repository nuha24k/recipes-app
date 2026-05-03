import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category_model.dart';
import '../models/meal_model.dart';

class HomeRepository {
  final http.Client client;

  HomeRepository({http.Client? client}) : client = client ?? http.Client();

  Future<List<CategoryModel>> getCategories() async {
    final response = await client.get(Uri.parse('https://www.themealdb.com/api/json/v1/1/categories.php'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List categories = data['categories'] ?? [];
      return categories.map((json) => CategoryModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  Future<List<MealModel>> searchMeals(String query) async {
    final response = await client.get(Uri.parse('https://www.themealdb.com/api/json/v1/1/search.php?s=$query'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List? meals = data['meals'];
      if (meals == null) return [];
      return meals.map((json) => MealModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to search meals');
    }
  }

  Future<List<MealModel>> getMealsByCategory(String category) async {
    final response = await client.get(Uri.parse('https://www.themealdb.com/api/json/v1/1/filter.php?c=$category'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List? meals = data['meals'];
      if (meals == null) return [];
      return meals.map((json) => MealModel.fromJson(json)).toList();
    } else {
      throw Exception('Failed to get meals by category');
    }
  }
}
