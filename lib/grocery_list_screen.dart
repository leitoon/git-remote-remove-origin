import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
  bool _loaded = false;


  @override
  void initState() {
    super.initState();
    _filteredItems = [];
    // assign the filtered items
  
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_loaded) {
      _loaded = true;
      _loadGroceryItems();
    }
  }


  Future<void> _loadGroceryItems() async {
  const MethodChannel channel = MethodChannel('flutter/services');

  final String response =
      await channel.invokeMethod<String>('loadString') ?? '[]';

  final List<dynamic> data = json.decode(response);

  setState(() {
    _groceryItems = data
        .map(
          (item) => GroceryItem(
            name: item['name'],
            category: item['category'],
            tag: item['tag'],
          ),
        )
        .toList();

    _filteredItems = _groceryItems;
  });
}


  void _addGroceryItem(String name, String category, String tag) {
    setState(() {
      _groceryItems.clear();
      _groceryItems.add(
        GroceryItem(name: name, category: category, tag: tag),
      );
      _filteredItems = _filterItems();
    });
  }

  List<GroceryItem> _filterItems() {
    if (_selectedCategory == null || _selectedCategory == 'All Categories') {
      return _groceryItems;
    }

    return _groceryItems
        .where((item) => item.category == _selectedCategory)
        .toList();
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
            itemBuilder: (context) => _categories
                .map(
                  (category) => PopupMenuItem<String>(
                    value: category,
                    child: Text(category),
                  ),
                )
                .toList(),
            onSelected: (value) {
              setState(() {
                _selectedCategory = value;
                _filteredItems = _filterItems();
              });
            },
          ),
        ],
      ),
      body: _filteredItems?.isEmpty ??
              false // Check if the grocery list is empty
          ? Center(child: Text( 'No items found')) // Placeholder for empty state message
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
                                "Grocery item : ${_filteredItems?[index].name}", // Grocery item name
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
                                  color: _filteredItems![index].tag == 'Pending'
                                      ? const Color(0xFFa93c32)
                                      : const Color(0xFF1ba94c),
                                  // set the background color of container ex. if tag is pending set Color(0xFFa93c32) color otherwise set background color Color(0xFF1ba94c)
                                ),
                                child: Text(
                                  _filteredItems![index].tag, // Grocery item tag
                                  style:
                                      const TextStyle(color: Color(0xFFFFFFFF)),
                                ),
                                alignment: Alignment.center,
                              ),
                            ],
                          ),
                          Text(
                            "Grocery category : ${_filteredItems?[index].category}", // Grocery item category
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
        onPressed: _showAddItemDialog,
        backgroundColor: const Color(0xFF097bbf),
        child: const Icon(Icons.add, color: Color(0xFFFFFFFF)),
      ),
    );
  }
}
