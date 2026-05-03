import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/recipe_card.dart';
import '../bloc/home_bloc.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';
import '../../data/repositories/home_repository.dart';
import '../../data/models/meal_model.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeBloc(repository: HomeRepository())..add(FetchHomeData()),
      child: Scaffold(
        backgroundColor: const Color(0xFF121212), // Deep dark background
        body: const _HomePageBody(),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: const Color(0xFF1A1A1A),
          selectedItemColor: Colors.white,
          unselectedItemColor: Colors.grey,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_border_rounded),
              label: 'Saved',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag_outlined),
              label: 'Cart',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

class _HomePageBody extends StatelessWidget {
  const _HomePageBody();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          if (state is HomeInitial || state is HomeLoading) {
            return const Center(child: CircularProgressIndicator(color: Colors.white));
          } else if (state is HomeError) {
            return Center(child: Text(state.message, style: const TextStyle(color: Colors.red)));
          } else if (state is HomeLoaded) {
            return _buildContent(context, state);
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildContent(BuildContext context, HomeLoaded state) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recipes',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.grey.shade800,
                child: const Icon(Icons.person, color: Colors.white, size: 24),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Search Bar
          TextField(
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Search',
              hintStyle: const TextStyle(color: Colors.grey),
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              filled: true,
              fillColor: Colors.transparent,
              contentPadding: const EdgeInsets.symmetric(vertical: 16),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(32),
                borderSide: BorderSide(color: Colors.grey.shade800),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(32),
                borderSide: const BorderSide(color: Colors.white),
              ),
            ),
            onSubmitted: (value) {
              if (value.trim().isNotEmpty) {
                context.read<HomeBloc>().add(SearchRecipes(value));
              }
            },
          ),
          const SizedBox(height: 24),

          // Filter Chips
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: state.categories.map((category) {
                return Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: GestureDetector(
                    onTap: () {
                      context.read<HomeBloc>().add(SelectCategory(category.name));
                    },
                    child: _buildFilterChip(
                      category.name,
                      isSelected: state.activeCategory == category.name,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 32),

          // Section Title
          Text(
            state.searchQuery.isNotEmpty ? 'Search Results' : 'Ready to cook',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 24),

          // Recipe List
          Expanded(
            child: state.meals.isEmpty
                ? const Center(child: Text("No recipes found.", style: TextStyle(color: Colors.grey)))
                : SingleChildScrollView(
                    child: _buildBentoLayout(state.meals),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildBentoLayout(List<MealModel> meals) {
    List<Widget> leftCol = [];
    List<Widget> rightCol = [];

    for (int i = 0; i < meals.length; i++) {
      final meal = meals[i];
      // alternate heights for bento effect: 280, 220
      final isTall = (i % 4 == 0) || (i % 4 == 3); // 280 on left (0), 220 on right (1), 220 on left (2), 280 on right (3) - wait, this creates stagger.
      // Let's just alternate based on index
      final height = isTall ? 280.0 : 220.0;
      
      final card = Padding(
        padding: const EdgeInsets.only(bottom: 16),
        child: VerticalRecipeCard(
          title: meal.name,
          metadata: meal.category ?? meal.area ?? 'Delicious',
          imageUrl: meal.thumb,
          height: height,
        ),
      );

      if (i % 2 == 0) {
        leftCol.add(card);
      } else {
        rightCol.add(card);
      }
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: Column(children: leftCol)),
        const SizedBox(width: 16),
        Expanded(child: Column(children: rightCol)),
      ],
    );
  }

  Widget _buildFilterChip(String label, {bool isSelected = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: isSelected ? Colors.grey.shade900 : Colors.transparent,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(
          color: isSelected ? Colors.grey.shade700 : Colors.grey.shade800,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
