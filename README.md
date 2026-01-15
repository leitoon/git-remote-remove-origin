# Flutter: Grocery List App

Create a grocery list app, as shown below. Application requirements follow, and the finished application must pass all the unit tests.

## Environment

- Flutter 3.3.20
- Dart 2.18.6

## Read-Only Files

- test/\*

## Commands

- run:

```bash
flutter build web && flutter run --release --device-id web-server --web-hostname 0.0.0.0 --web-port 8000
```

- install:

```bash
flutter build web
```

- test:

```bash
flutter build web && flutter test
```

## Application Demo

![An app allows users to add grocery items, filter them by category, and track their status (Pending or Bought)](https://hrcdn.net/s3_pub/istreet-assets/mslJa9mQ0IeQYF71wIQq3g/1919106.gif)

## Functionality Requirements

Complete the implementation according to these requirements:

- Display a list of grocery items with details such as name, category, and status (Pending or Bought).
- Each item is rendered in a styled container with the following details:
  - Item Name (e.g., "Milk") [String].
  - Category (e.g., "Dairy"). [String].
  - Status Tag:
    - Displayed as a colored label (Pending = Red, Bought = Green) [String].
- Users can add grocery items using a floating action button. When clicked, it opens a form for:
  - Item Name: A TextField for input.
  - Category: A dropdown to select a category.
  - Status: A dropdown to select Pending or Bought.
- A filter icon in the AppBar opens a dropdown menu.
- Users can filter the grocery list by selecting a specific category or viewing all categories.
- If the grocery list data is empty, display an error message: "No items found".

## Testing Requirements

Initially, the file is filled with boilerplate code. Note the following:

- All grocery item names must be rendered as a `<Text>` element.
- All grocery item categories must be rendered as a `<Text>` element.
- All grocery item status tags (e.g., "Pending", "Bought") must be rendered as a `<Text>` element.
- The button for adding a grocery item should be rendered as an `<Icons>` element.
- All category options displayed in the filter dropdown must be rendered as a `<Text>` element.
- The input field for adding a grocery item's name must be rendered as a `<TextField>` element.
- The category selection field must be rendered as a `<DropdownButtonFormField>` element.
- The tag selection field must be rendered as a `<DropdownButtonFormField>` element.
- The "Add" button in the dialog box must be rendered as a `<Text>` element.
- The filter icon in the app bar must be rendered as an `<Icons>` element.
- The "Cancel" button used to close the dialog box must be rendered as a `<Text>` element.
- If the grocery list is empty, an error message should be displayed as a `<Text>` element with the content "No items found".
- Error text like "Please enter a name and select a category." should be rendered as a `<Text>` element when adding an empty grocery item.

The component has these testID attributes for test cases and certain classes and IDs for rendering purposes. They should not be changed.
