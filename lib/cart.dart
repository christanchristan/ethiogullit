import 'package:flutter/material.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // demo cart items
  List<Map<String, dynamic>> cart = [
    {'title': 'Product A', 'price': 1200, 'qty': 1},
    {'title': 'Product B', 'price': 850, 'qty': 2},
  ];

  int get total => cart.fold(0, (sum, it) => sum + (it['price'] as int) * (it['qty'] as int));

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.all(12),
            itemBuilder: (context, i) {
              final item = cart[i];
              return ListTile(
                leading: Container(width: 56, height: 56, color: Colors.grey[200], child: const Icon(Icons.image)),
                title: Text(item['title']),
                subtitle: Text('ETB ${item['price']}'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: () {
                      setState(() {
                        if (item['qty'] > 1) item['qty']--;
                      });
                    }),
                    Text('${item['qty']}'),
                    IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () {
                      setState(() => item['qty']++);
                    }),
                  ],
                ),
              );
            },
            separatorBuilder: (_, __) => const Divider(),
            itemCount: cart.length,
          ),
        ),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: Colors.grey.shade100, border: Border(top: BorderSide(color: Colors.grey.shade300))),
          child: Row(
            children: [
              Text('Total: ETB $total', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const Spacer(),
              ElevatedButton(onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Checkout (demo)')));
              }, child: const Text('Checkout')),
            ],
          ),
        ),
      ],
    );
  }
}
