class GroceryItem {
  final String name;
  final String category;
  String tag;

  GroceryItem(
      {required this.name, required this.category, this.tag = 'Pending'});
}
