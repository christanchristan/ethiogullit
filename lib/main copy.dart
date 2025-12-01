import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _menuOpen = false;
  String? _selectedCategory;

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

  // Subcategories with icons (more items added for demonstration)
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
    'Beauty': [
      {'name': 'Makeup', 'icon': Icons.brush},
      {'name': 'Skin Care', 'icon': Icons.face},
      {'name': 'Perfume', 'icon': Icons.spa},
      {'name': 'Hair Care', 'icon': Icons.cut},
      {'name': 'Nails', 'icon': Icons.color_lens},
      {'name': 'Fragrance', 'icon': Icons.local_florist},
    ],
    'Toys': [
      {'name': 'Kids Toys', 'icon': Icons.extension},
      {'name': 'Learning Toys', 'icon': Icons.lightbulb},
      {'name': 'Outdoor Toys', 'icon': Icons.park},
      {'name': 'Board Games', 'icon': Icons.casino},
    ],
    'Home': [
      {'name': 'Furniture', 'icon': Icons.chair},
      {'name': 'Kitchen', 'icon': Icons.kitchen},
      {'name': 'Decor', 'icon': Icons.home_filled},
      {'name': 'Lighting', 'icon': Icons.light},
      {'name': 'Bedding', 'icon': Icons.bed},
      {'name': 'Gardening', 'icon': Icons.grass},
    ],
    'Sports': [
      {'name': 'Gym', 'icon': Icons.fitness_center},
      {'name': 'Football', 'icon': Icons.sports_soccer},
      {'name': 'Basketball', 'icon': Icons.sports_basketball},
      {'name': 'Running', 'icon': Icons.directions_run},
      {'name': 'Cycling', 'icon': Icons.directions_bike},
    ],
    'Phones': [
      {'name': 'Samsung', 'icon': Icons.mobile_friendly},
      {'name': 'iPhone', 'icon': Icons.phone_iphone},
      {'name': 'Huawei', 'icon': Icons.phone_android},
      {'name': 'Infinix', 'icon': Icons.phone_android_outlined},
    ],
    'Computers': [
      {'name': 'Laptop', 'icon': Icons.laptop},
      {'name': 'Desktop', 'icon': Icons.desktop_windows},
      {'name': 'Accessories', 'icon': Icons.cable},
      {'name': 'Servers', 'icon': Icons.storage},
    ],
  };

  // Flash Deals horizontal list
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
              child: Text('Deal ${i + 1}\nSave 30%!',
                  textAlign: TextAlign.center),
            ),
          );
        },
      ),
    );
  }

  // Recommended products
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

  // Horizontal scrolling top categories (2 rows)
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

  // Subcategory list (allow more than 2 rows, scroll horizontal)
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
          height: 320, // taller to allow more rows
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

  Widget _subItem(Map<String, dynamic> item) {
    return Container(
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: Image.network(
                'https://picsum.photos/id/1015/800/1200',
                fit: BoxFit.cover,
              ),
            ),

            // Overlay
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

                  // Search Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: TextField(
                      readOnly: true,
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

                  const SizedBox(height: 20),

                  // Show subcategories
                  if (_selectedCategory != null) _subCategoryList(),

                  // Main menu content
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
