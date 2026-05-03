import 'package:flutter_bloc/flutter_bloc.dart';
import 'home_event.dart';
import 'home_state.dart';
import '../../data/repositories/home_repository.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository repository;

  HomeBloc({required this.repository}) : super(HomeInitial()) {
    on<FetchHomeData>(_onFetchHomeData);
    on<SearchRecipes>(_onSearchRecipes);
    on<SelectCategory>(_onSelectCategory);
  }

  Future<void> _onFetchHomeData(FetchHomeData event, Emitter<HomeState> emit) async {
    emit(HomeLoading());
    try {
      final categories = await repository.getCategories();
      
      // Default: fetch meals from the first category if available
      final String firstCategory = categories.isNotEmpty ? categories.first.name : '';
      final meals = await repository.getMealsByCategory(firstCategory);
      
      emit(HomeLoaded(
        categories: categories,
        meals: meals,
        activeCategory: firstCategory,
      ));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> _onSearchRecipes(SearchRecipes event, Emitter<HomeState> emit) async {
    final currentState = state;
    if (currentState is HomeLoaded) {
      emit(HomeLoading());
      try {
        final meals = await repository.searchMeals(event.query);
        // When searching, clear active category selection visually if you want, 
        // or just keep it but change the meals. Let's clear active category.
        emit(currentState.copyWith(
          meals: meals,
          activeCategory: '',
          searchQuery: event.query,
        ));
      } catch (e) {
        emit(HomeError(e.toString()));
      }
    } else {
      // Handle search before data is loaded (unlikely, but good to handle)
      emit(HomeLoading());
      try {
        final categories = await repository.getCategories();
        final meals = await repository.searchMeals(event.query);
        emit(HomeLoaded(
          categories: categories,
          meals: meals,
          activeCategory: '',
          searchQuery: event.query,
        ));
      } catch (e) {
        emit(HomeError(e.toString()));
      }
    }
  }

  Future<void> _onSelectCategory(SelectCategory event, Emitter<HomeState> emit) async {
    final currentState = state;
    if (currentState is HomeLoaded) {
      emit(HomeLoading());
      try {
        final meals = await repository.getMealsByCategory(event.category);
        emit(currentState.copyWith(
          meals: meals,
          activeCategory: event.category,
          searchQuery: '', // clear search query when selecting a category
        ));
      } catch (e) {
        emit(HomeError(e.toString()));
      }
    }
  }
}
