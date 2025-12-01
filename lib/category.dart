import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class CategoryPage extends StatefulWidget {
  const CategoryPage({super.key});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  final List<Map<String, dynamic>> categories = const [
    {'name': 'Popular Products', 'url': 'https://yonasking.pythonanywhere.com/'},
    {'name': 'Recommendations', 'url': 'https://yonasking.pythonanywhere.com/'},
    {'name': 'Electronics', 'url': 'https://yonasking.pythonanywhere.com/'},
    {'name': 'Apparel', 'url': 'https://yonasking.pythonanywhere.com/'},
    {'name': 'Machinery', 'url': 'https://yonasking.pythonanywhere.com/'},
    {'name': 'Beauty', 'url': 'https://yonasking.pythonanywhere.com/'}, 
    {'name': 'Toys', 'url': 'https://yonasking.pythonanywhere.com/'},
    {'name': 'Home & Garden', 'url': 'https://yonasking.pythonanywhere.com/'},
    {'name': 'Sports', 'url': 'https://yonasking.pythonanywhere.com/'},
    {'name': 'Automotive', 'url': 'https://yonasking.pythonanywhere.com/'},
    {'name': 'Phones', 'url': 'https://wondimagegn.pythonanywhere.com/categories/phones/'},
    {'name': 'Computers', 'url': 'https://yonasking.pythonanywhere.com/'},
    {'name': 'Smart Watches', 'url': 'https://yonasking.pythonanywhere.com/'},
    {'name': 'Furniture', 'url': 'https://yonasking.pythonanywhere.com/'},
    {'name': 'Shoes', 'url': 'https://wondimagegn.pythonanywhere.com/categories/shoes/'},
    {'name': 'Bags', 'url': 'https://wondimagegn.pythonanywhere.com/categories/bags/'},
    {'name': 'Baby Products', 'url': 'https://wondimagegn.pythonanywhere.com/categories/baby/'},
    {'name': 'Groceries', 'url': 'https://wondimagegn.pythonanywhere.com/categories/groceries/'},
    {'name': 'Jewelry', 'url': 'https://wondimagegn.pythonanywhere.com/categories/jewelry/'},
    {'name': 'Health', 'url': 'https://wondimagegn.pythonanywhere.com/categories/health/'},
    {'name': 'Office Supplies', 'url': 'https://wondimagegn.pythonanywhere.com/categories/office/'},
    {'name': 'Pet Supplies', 'url': 'https://wondimagegn.pythonanywhere.com/categories/pets/'},
  ];

  int selectedIndex = 0;
  late final WebViewController _webViewController;

  @override
  void initState() {
    super.initState();
    _webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(categories[selectedIndex]['url']));
  }

  void _onCategorySelected(int index) {
    setState(() {
      selectedIndex = index;
      _webViewController.loadRequest(Uri.parse(categories[selectedIndex]['url']));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // LEFT CATEGORY BUTTONS
        Container(
          width: 140,
          color: Colors.grey.shade100,
          child: ListView.builder(
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final isSelected = index == selectedIndex;
              return GestureDetector(
                onTap: () => _onCategorySelected(index),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  color: isSelected ? Colors.blue.shade100 : Colors.transparent,
                  child: Text(
                    categories[index]['name'],
                    style: TextStyle(
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                      color: isSelected ? Colors.blueAccent : Colors.black,
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        // RIGHT WEBVIEW
        Expanded(
          child: WebViewWidget(controller: _webViewController),
        ),
      ],
    );
  }
}
