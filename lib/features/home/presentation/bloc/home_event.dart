import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

class FetchHomeData extends HomeEvent {}

class SearchRecipes extends HomeEvent {
  final String query;

  const SearchRecipes(this.query);

  @override
  List<Object> get props => [query];
}

class SelectCategory extends HomeEvent {
  final String category;

  const SelectCategory(this.category);

  @override
  List<Object> get props => [category];
}
