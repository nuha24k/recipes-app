class MealModel {
  final String id;
  final String name;
  final String thumb;
  final String? category;
  final String? area;

  MealModel({
    required this.id,
    required this.name,
    required this.thumb,
    this.category,
    this.area,
  });

  factory MealModel.fromJson(Map<String, dynamic> json) {
    return MealModel(
      id: json['idMeal'] as String,
      name: json['strMeal'] as String,
      thumb: json['strMealThumb'] as String,
      category: json['strCategory'] as String?,
      area: json['strArea'] as String?,
    );
  }
}
