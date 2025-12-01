import 'package:flutter/material.dart';
import 'home.dart';
import 'category.dart';
import 'messenger.dart';
import 'cart.dart';
import 'lwam.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const EthioComApp());
}

class EthioComApp extends StatelessWidget {
  const EthioComApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EthioCommercial',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.orange,
        snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
      ),
      home: const RootScreen(),
    );
  }
}

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  int _currentIndex = 0;

  // Pages (all Flutter)
  static const List<Widget> _pages = <Widget>[
    
    HomePage(),
    CategoryPage(),
  
    MessengerPage(),
    CartPage(),
    LWAMPage(),
  ];

  void _onTap(int index) => setState(() => _currentIndex = index);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar can change per page if desired
      appBar: AppBar(
        title: const Text('EthioCommercial'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Quick search: show a dialog / navigate to search page
              showSearch(context: context, delegate: _SimpleSearchDelegate());
            },
          )
        ],
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onTap,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey[600],
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.category), label: 'Categories'),
          BottomNavigationBarItem(icon: Icon(Icons.message), label: 'Messenger'),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance), label: 'LWAM'),
        ],
      ),
    );
  }
}

/// Very small search delegate for demonstration
class _SimpleSearchDelegate extends SearchDelegate<String?> {
  final List<String> _suggestions = [
    'phone',
    'laptop',
    'shoes',
    'furniture',
    'toys',
    'beauty',
  ];

  @override
  List<Widget>? buildActions(BuildContext context) => [
        IconButton(onPressed: () => query = '', icon: const Icon(Icons.clear))
      ];

  @override
  Widget? buildLeading(BuildContext context) =>
      IconButton(onPressed: () => close(context, null), icon: const Icon(Icons.arrow_back));

  @override
  Widget buildResults(BuildContext context) {
    return Center(child: Text('Search results for "$query" (demo)'));
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final suggestions = query.isEmpty
        ? _suggestions
        : _suggestions.where((s) => s.contains(query.toLowerCase())).toList();
    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, i) => ListTile(
        title: Text(suggestions[i]),
        onTap: () => query = suggestions[i],
      ),
    );
  }
}
