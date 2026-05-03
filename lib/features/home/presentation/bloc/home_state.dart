import 'package:equatable/equatable.dart';
import '../../data/models/category_model.dart';
import '../../data/models/meal_model.dart';

abstract class HomeState extends Equatable {
  const HomeState();
  
  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<CategoryModel> categories;
  final List<MealModel> meals;
  final String activeCategory;
  final String searchQuery;

  const HomeLoaded({
    required this.categories,
    required this.meals,
    this.activeCategory = '',
    this.searchQuery = '',
  });

  HomeLoaded copyWith({
    List<CategoryModel>? categories,
    List<MealModel>? meals,
    String? activeCategory,
    String? searchQuery,
  }) {
    return HomeLoaded(
      categories: categories ?? this.categories,
      meals: meals ?? this.meals,
      activeCategory: activeCategory ?? this.activeCategory,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [categories, meals, activeCategory, searchQuery];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object> get props => [message];
}
