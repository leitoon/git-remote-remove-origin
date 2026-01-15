import 'package:flutter/material.dart';
import 'package:grocery_list_app/add_grocery_item.dart';
import 'package:grocery_list_app/grocery_model.dart';

class GroceryListScreen extends StatefulWidget {
  const GroceryListScreen({Key? key}) : super(key: key);

  @override
  _GroceryListScreenState createState() => _GroceryListScreenState();
}

class _GroceryListScreenState extends State<GroceryListScreen> {
  List<GroceryItem> _groceryItems = [];
  final List<String> _categories = [
    'All Categories',
    'Dairy',
    'Fruits',
    'Bakery',
    'Vegetables'
  ];
  String? _selectedCategory;
  List<GroceryItem>? _filteredItems;

  @override
  void initState() {
    super.initState();
    _filteredItems = [];
    // assign the filtered items
    _loadGroceryItems();
  }

  Future<void> _loadGroceryItems() async {
    final String response = "";
    // add logic here to load the grocery item
  }

  void _addGroceryItem(String name, String category, String tag) {
    // add logic here to add grocery item
  }

  List<GroceryItem> _filterItems() {
    if (_selectedCategory == null || _selectedCategory!.isEmpty) {
      return _groceryItems;
    }
    return []; // add logic here to filter items
  }

  void _showAddItemDialog() {
    showDialog(
      context: context,
      builder: (context) => AddItemDialog(
        categories: _categories,
        onAddItem: _addGroceryItem,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1ba94c),
        title: const Text(
          'Grocery List',
          style: TextStyle(color: Color(0xFFFFFFFF)),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(
              Icons.filter_list,
              color: Color(0xFFFFFFFF),
            ),
            tooltip: 'Filter by Category',
            onSelected: (value) {
              // add the logic to select the category and filter
            },
            itemBuilder: (context) => [
              // add the logic to show category list
            ],
          ),
        ],
      ),
      body: _filteredItems?.isEmpty ??
              false // Check if the grocery list is empty
          ? Center(child: Text("")) // Placeholder for empty state message
          : ListView.builder(
              itemCount: _filteredItems?.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFF1ba94c)),
                        borderRadius: BorderRadius.circular(12)),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Grocery item : ", // Grocery item name
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF000000),
                                ),
                              ),
                              Container(
                                height: 20,
                                width: 80,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(4),
                                  // set the background color of container ex. if tag is pending set Color(0xFFa93c32) color otherwise set background color Color(0xFF1ba94c)
                                ),
                                child: Text(
                                  "", // Grocery item tag
                                  style:
                                      const TextStyle(color: Color(0xFFFFFFFF)),
                                ),
                                alignment: Alignment.center,
                              ),
                            ],
                          ),
                          Text(
                            "Grocery category : ", // Grocery item category
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF000000),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // add the logic to open the add category dialog
        },
        backgroundColor: const Color(0xFF097bbf),
        child: const Icon(Icons.add, color: Color(0xFFFFFFFF)),
      ),
    );
  }
}
