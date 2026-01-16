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
              name = value;
            },
          ),
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(labelText: 'Category'),
            items: widget.categories
                .where((c) => c != 'All Categories')
                .map(
                  (category) => DropdownMenuItem<String>(
                    value: category,
                    child: Text(category),
                  ),
                )
                .toList(),

            onChanged: (value) {
              setState(() {
                selectedCategory = value;
              });
            }, // add the logic to add the category list item
          ),
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(labelText: 'Tag'),
            value: selectedTag,
            items: ['Pending', 'Bought']
                .map(
                  (tag) => DropdownMenuItem<String>(
                    value: tag,
                    child: Text(tag),
                  ),
                )
                .toList(),
            onChanged: (value) {
              setState(() {
                selectedTag = value!;
              });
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
            Navigator.of(context).pop();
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
            if (name.isEmpty || selectedCategory == null) {
              setState(() {
                errorMessage = 'Please enter a name and select a category.';
              });
              return;
            }

            widget.onAddItem(name, selectedCategory!, selectedTag);
            Navigator.of(context).pop();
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
