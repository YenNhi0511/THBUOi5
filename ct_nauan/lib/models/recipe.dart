class Recipe {
  final String id;
  final String name;
  final String description;
  final String image;
  final List<String> ingredients;
  final List<String> steps;
  final String category;
  final String prepTime;
  final String cookTime;
  final int servings;
  final String difficulty;

  Recipe({
    required this.id,
    required this.name,
    required this.description,
    required this.image,
    required this.ingredients,
    required this.steps,
    required this.category,
    required this.prepTime,
    required this.cookTime,
    required this.servings,
    required this.difficulty,
  });
}
