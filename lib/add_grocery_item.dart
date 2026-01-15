import 'package:flutter/material.dart';

class AddItemDialog extends StatefulWidget {
  final List<String> categories;
  final void Function(String name, String category, String tag) onAddItem;

  const AddItemDialog({
    Key? key,
    required this.categories,
    required this.onAddItem,
  }) : super(key: key);

  @override
  _AddItemDialogState createState() => _AddItemDialogState();
}

class _AddItemDialogState extends State<AddItemDialog> {
  String name = '';
  String? selectedCategory;
  String selectedTag = 'Pending';
  String? errorMessage;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add Grocery Item'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            decoration: const InputDecoration(labelText: 'Item Name'),
            onChanged: (value) {
              // add the logic to add the category item name
            },
          ),
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(labelText: 'Category'),
            items: [], // add the logic to add the category list item
            onChanged: (value) {
              // add the logic to add the category
            },
          ),
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(labelText: 'Tag'),
            value: selectedTag,
            items: [], // add the logic to add the tag [eg. Pending, Bought]
            onChanged: (value) {
              // add the logic to add the tag
            },
          ),
          if (errorMessage != null) // Show error message if exists
            Padding(
              padding: const EdgeInsets.only(top: 8.0),
              child: Text(
                errorMessage!,
                style: TextStyle(color: Colors.red),
              ),
            ),
        ],
      ),
      actions: [
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF097bbf),
          ),
          onPressed: () {
            // add logic to close the dialog
          },
          child: const Text(
            'Cancel',
            style: TextStyle(color: Color(0xFFFFFFFF)),
          ),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF097bbf),
          ),
          onPressed: () {
            // add the logic here to add the grocery item
          },
          child: const Text(
            'Add',
            style: TextStyle(color: Color(0xFFFFFFFF)),
          ),
        ),
      ],
    );
  }
}
