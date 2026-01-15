import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_list_app/add_grocery_item.dart';
import 'package:grocery_list_app/grocery_list_screen.dart';

void main() {
  const String mockJsonData = '''
  [
      {
          "name": "Milk",
          "category": "Dairy",
          "tag": "Pending"
      },
      {
          "name": "Apples",
          "category": "Fruits",
          "tag": "Completed"
      }
  ]
  ''';

  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized();
    const MethodChannel channel = MethodChannel('flutter/services');
    channel.setMockMethodCallHandler((MethodCall methodCall) async {
      if (methodCall.method == 'loadString') {
        return mockJsonData;
      }
      return null;
    });
  });

  tearDown(() {
    const MethodChannel channel = MethodChannel('flutter/services');
    channel.setMockMethodCallHandler(null);
  });

  testWidgets('displays Grocery list when data is loaded',
      (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: GroceryListScreen()));
    await tester.pumpAndSettle();
    print('Checking Grocery name found...');
    expect(find.text('Grocery item : Milk'), findsOneWidget);
    print('Grocery name found...');

    print('Checking Grocery category found...');
    expect(find.text('Grocery category : Dairy'), findsOneWidget);
    print('Grocery category found...');

    print('Checking Grocery tag found...');
    expect(find.text('Pending'), findsOneWidget);
    print('Grocery tag found...');
  });

  testWidgets(
      'shows no items found message when filtered category has no items',
      (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: GroceryListScreen()));
    await tester.pumpAndSettle();
    print(
        'Checking Shows no items found message when filtered category has no items...');
    await tester.tap(find.byIcon(Icons.filter_list));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Bakery'));
    await tester.pumpAndSettle();

    expect(find.text("No items found"), findsOneWidget);
    print(
        'Shows no items found message when filtered category has no items...');
  });

  testWidgets('add a new grocery item and displays it in the list',
      (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: GroceryListScreen()));
    await tester.pumpAndSettle();
    print('Checking Add a new grocery item and displays it in the list...');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'Bread');
    await tester.tap(find.byType(DropdownButtonFormField<String>).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bakery').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(find.text('Grocery item : Bread'), findsOneWidget);
    expect(find.text('Grocery category : Bakery'), findsOneWidget);
    expect(find.text('Pending'), findsOneWidget);
    print('Add a new grocery item and displays it in the list...');
  });

  testWidgets(
      'shows error message when trying to add item without name or category',
      (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: GroceryListScreen()));
    await tester.pumpAndSettle();
    print(
        'Checking Shows error message when trying to add item without name or category...');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(find.text('Please enter a name and select a category.'),
        findsOneWidget);
    print(
        'Shows error message when trying to add item without name or category...');
  });

  testWidgets('closes the dialog when cancel is pressed',
      (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: GroceryListScreen()));
    await tester.pumpAndSettle();
    print('Checking Closes the dialog when cancel is pressed...');
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(find.text('Add Grocery Item'), findsNothing);
    print('Closes the dialog when cancel is pressed...');
  });

  testWidgets('Filter menu items are displayed correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(home: GroceryListScreen()));
    await tester.pumpAndSettle();
    print('Checking Filter menu items are displayed correctly...');
    await tester.tap(find.byIcon(Icons.filter_list));
    await tester.pumpAndSettle();

    expect(find.text('All Categories'), findsOneWidget);
    expect(find.text('Dairy'), findsOneWidget);
    expect(find.text('Fruits'), findsOneWidget);
    expect(find.text('Bakery'), findsOneWidget);
    expect(find.text('Vegetables'), findsOneWidget);
    print('Filter menu items are displayed correctly...');
  });
  testWidgets('Add button does not add item if name is empty',
      (WidgetTester tester) async {
    final categories = ['Dairy', 'Fruits', 'Bakery'];
    String? addedName;
    String? addedCategory;
    String? addedTag;

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: AddItemDialog(
          categories: categories,
          onAddItem: (name, category, tag) {
            addedName = name;
            addedCategory = category;
            addedTag = tag;
          },
        ),
      ),
    ));
    print("Checking Add button does not add item if name is empty...");
    await tester.tap(find.byType(DropdownButtonFormField<String>).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Fruits').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(addedName, isNull);
    expect(addedCategory, isNull);
    expect(addedTag, isNull);
    print("Add button does not add item if name is empty...");
  });

  testWidgets('Add item successfully', (WidgetTester tester) async {
    final categories = ['Dairy', 'Fruits', 'Bakery'];
    String? addedName;
    String? addedCategory;
    String? addedTag;

    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: AddItemDialog(
          categories: categories,
          onAddItem: (name, category, tag) {
            addedName = name;
            addedCategory = category;
            addedTag = tag;
          },
        ),
      ),
    ));
    print("Checking Add item successfully...");
    await tester.enterText(find.byType(TextField), 'Bread');
    await tester.tap(find.byType(DropdownButtonFormField<String>).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bakery').last);
    await tester.pumpAndSettle();
    await tester.tap(find.byType(DropdownButtonFormField<String>).last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bought').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(addedName, 'Bread');
    expect(addedCategory, 'Bakery');
    expect(addedTag, 'Bought');
    print("Add item successfully...");
  });
}
