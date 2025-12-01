// home_page.dart
import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _menuOpen = false;
  String? _selectedCategory;
  final TextEditingController _searchController = TextEditingController();

  // Top categories
  static const List<Map<String, dynamic>> _categories = [
    {'name': 'Electronics', 'icon': Icons.electrical_services},
    {'name': 'Fashion', 'icon': Icons.shopping_bag},
    {'name': 'Beauty', 'icon': Icons.brush},
    {'name': 'Toys', 'icon': Icons.toys},
    {'name': 'Home', 'icon': Icons.home},
    {'name': 'Sports', 'icon': Icons.sports_soccer},
    {'name': 'Phones', 'icon': Icons.phone_android},
    {'name': 'Computers', 'icon': Icons.laptop},
    {'name': 'Accessories', 'icon': Icons.cable},
    {'name': 'Groceries', 'icon': Icons.shopping_cart},
    {'name': 'Health', 'icon': Icons.health_and_safety},
  ];

  // Subcategories
  static const Map<String, List<Map<String, dynamic>>> _subCategories = {
    'Electronics': [
      {'name': 'Laptops', 'icon': Icons.laptop_mac},
      {'name': 'Phones', 'icon': Icons.phone_android},
      {'name': 'TV', 'icon': Icons.tv},
      {'name': 'Camera', 'icon': Icons.camera_alt},
      {'name': 'Printer', 'icon': Icons.print},
      {'name': 'Audio', 'icon': Icons.headphones},
      {'name': 'Smart Watches', 'icon': Icons.watch},
      {'name': 'Drones', 'icon': Icons.airplanemode_active},
    ],
    'Fashion': [
      {'name': 'Men', 'icon': Icons.male},
      {'name': 'Women', 'icon': Icons.female},
      {'name': 'Kids', 'icon': Icons.child_care},
      {'name': 'Shoes', 'icon': Icons.shopping_bag},
      {'name': 'Bags', 'icon': Icons.card_travel},
      {'name': 'Watches', 'icon': Icons.watch},
      {'name': 'Hats', 'icon': Icons.sports_handball},
      {'name': 'Jewelry', 'icon': Icons.diamond},
    ],
    // ... add other subcategories as needed
  };

  // Flash Deals
  Widget _flashDeals() {
    return SizedBox(
      height: 140,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        itemCount: 6,
        itemBuilder: (context, i) {
          return Container(
            width: 220,
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: Colors.orange.shade100,
            ),
            child: Center(
              child: Text('Deal ${i + 1}\nSave 30%!'),
            ),
          );
        },
      ),
    );
  }

  // Recommended Products
  Widget _recommendedProducts() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      itemCount: 6,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.78,
      ),
      itemBuilder: (context, index) {
        return Card(
          elevation: 2,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: Column(
            children: [
              Container(
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(10)),
                ),
                child: const Center(child: Icon(Icons.image, size: 48)),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text('Product ${index + 1}',
                    style: const TextStyle(fontWeight: FontWeight.bold)),
              ),
              Text('ETB ${(index + 1) * 200}',
                  style: const TextStyle(color: Colors.orange)),
            ],
          ),
        );
      },
    );
  }

  // Top Categories
  Widget _topCategories() {
    return SizedBox(
      height: 160,
      child: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        itemCount: (_categories.length / 2).ceil(),
        itemBuilder: (_, index) {
          int topIndex = index * 2;
          int bottomIndex = topIndex + 1;

          return Container(
            width: 100,
            margin: const EdgeInsets.only(right: 12),
            child: Column(
              children: [
                _categoryItem(_categories[topIndex]),
                const SizedBox(height: 10),
                if (bottomIndex < _categories.length)
                  _categoryItem(_categories[bottomIndex]),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _categoryItem(Map<String, dynamic> cat) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCategory = cat['name'];
          _menuOpen = false;
        });
      },
      child: Column(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: Colors.orange.shade50,
            child: Icon(cat['icon'], color: Colors.orange, size: 26),
          ),
          const SizedBox(height: 6),
          Text(cat['name'],
              style: const TextStyle(color: Colors.white, fontSize: 12),
              overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }

  // Subcategories
  Widget _subCategoryList() {
    final List<Map<String, dynamic>> items =
        _subCategories[_selectedCategory] ?? [];

    return Column(
      children: [
        Text(
          '$_selectedCategory',
          style: const TextStyle(
              fontWeight: FontWeight.bold, fontSize: 22, color: Colors.white),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 320,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: (items.length / 2).ceil(),
            itemBuilder: (_, index) {
              int top = index * 2;
              int bottom = top + 1;

              return Container(
                width: 110,
                margin: const EdgeInsets.only(right: 12),
                child: Column(
                  children: [
                    _subItem(items[top]),
                    const SizedBox(height: 10),
                    if (bottom < items.length) _subItem(items[bottom]),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // UPDATED: Tap subcategory to open search
  Widget _subItem(Map<String, dynamic> item) {
    return GestureDetector(
      onTap: () {
        // Open SearchPage with subcategory name as query
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SearchPage(query: item['name']),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.9),
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(0, 3))
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(item['icon'], size: 34, color: Colors.orange),
            const SizedBox(height: 6),
            Text(
              item['name'],
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                'https://picsum.photos/id/1015/800/1200',
                fit: BoxFit.cover,
              ),
            ),
            Positioned.fill(
              child: Container(color: Colors.black.withOpacity(0.3)),
            ),
            SingleChildScrollView(
              child: Column(
                children: [
                  // Menu Bar
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Menu',
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white)),
                        IconButton(
                          icon: Icon(
                              _menuOpen ? Icons.close : Icons.menu,
                              color: Colors.white,
                              size: 28),
                          onPressed: () {
                            setState(() {
                              _selectedCategory = null;
                              _menuOpen = !_menuOpen;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                  // Search Bar with Button
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            decoration: InputDecoration(
                              hintText: 'Search products, categories...',
                              prefixIcon: const Icon(Icons.search),
                              filled: true,
                              fillColor: Colors.white70,
                              border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: BorderSide.none),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {
                            final query = _searchController.text.trim();
                            if (query.isNotEmpty) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => SearchPage(query: query),
                                ),
                              );
                            }
                          },
                          style: ElevatedButton.styleFrom(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30)),
                              backgroundColor: Colors.orange),
                          child: const Icon(Icons.arrow_forward),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (_selectedCategory != null) _subCategoryList(),
                  if (_menuOpen && _selectedCategory == null) ...[
                    const Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Text('Top Categories',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                    ),
                    _topCategories(),
                    const Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Text('Flash Deals',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                    ),
                    _flashDeals(),
                    const Padding(
                      padding: EdgeInsets.all(12.0),
                      child: Text('Recommended For You',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                    ),
                    _recommendedProducts(),
                  ],
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// SEARCH PAGE (WebView)
class SearchPage extends StatefulWidget {
  final String query;
  const SearchPage({super.key, this.query = ''});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  late final WebViewController _controller;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    final searchUrl =
        "http://yonasking.pythonanywhere.com/search?q=${Uri.encodeQueryComponent(widget.query)}";

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => setState(() => _isLoading = true),
          onPageFinished: (_) => setState(() => _isLoading = false),
          onNavigationRequest: (_) => NavigationDecision.navigate,
        ),
      )
      ..loadRequest(Uri.parse(searchUrl));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search"),
        backgroundColor: Colors.orange,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          WebViewWidget(controller: _controller),
          if (_isLoading) const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}
