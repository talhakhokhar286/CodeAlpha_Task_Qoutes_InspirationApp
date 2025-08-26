class CategoryModel {
  final String name;
  final String icon; // Emoji ya icon string
  final List<int> colors; // Hex colors in int format

  CategoryModel({
    required this.name,
    required this.icon,
    required this.colors,
  });
}
