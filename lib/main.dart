import 'package:flutter/material.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final List<Map<String, dynamic>> foods = [
    {"name": "Nasi Goreng", "price": 18000, "qty": 0},
    {"name": "Ayam Geprek", "price": 22000, "qty": 0},
    {"name": "Mie Ayam", "price": 15000, "qty": 0},
    {"name": "Es Teh Manis", "price": 5000, "qty": 0},
  ];

  int get total {
    int sum = 0;
    for (var item in foods) {
      sum += (item["price"] as int) * (item["qty"] as int);
    }
    return sum;
  }

  List<Map<String, dynamic>> get cartItems =>
      foods.where((e) => e["qty"] > 0).toList();

  void openCartModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return DraggableScrollableSheet(
          expand: false,
          builder: (context, controller) {
            return Container(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Container(
                    width: 60,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Keranjang",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),

                  Expanded(
                    child: ListView.builder(
                      controller: controller,
                      itemCount: cartItems.length,
                      itemBuilder: (context, index) {
                        final item = cartItems[index];

                        return Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(child: Text(item["name"], style: const TextStyle(fontSize: 16))),

                              Text("x${item["qty"]}", style: const TextStyle(fontSize: 16)),

                              Text(
                                "Rp ${(item["price"] as int) * (item["qty"] as int)}",
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 16),
                  Text(
                    "Total: Rp $total",
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Checkout berhasil!")),
                      );
                    },
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40),
                      child: Text("Bayar Sekarang"),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Menu Makanan"),
      ),

      floatingActionButton: cartItems.isNotEmpty
          ? FloatingActionButton.extended(
        onPressed: openCartModal,
        icon: const Icon(Icons.shopping_cart),
        label: Text("Checkout (${cartItems.length})"),
      )
          : null,

      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: foods.length,
              itemBuilder: (context, index) {
                final item = foods[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  child: ListTile(
                    title: Text(item["name"]),
                    subtitle: Text("Rp ${item["price"]}"),

                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: () {
                            setState(() {
                              if (item["qty"] > 0) item["qty"]--;
                            });
                          },
                          icon: const Icon(Icons.remove_circle_outline),
                        ),

                        /// ================================
                        /// ANIMATED QTY
                        /// ================================
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          transitionBuilder: (child, anim) => ScaleTransition(scale: anim, child: child),
                          child: Text(
                            "${item["qty"]}",
                            key: ValueKey(item["qty"]),
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),

                        IconButton(
                          onPressed: () {
                            setState(() {
                              item["qty"]++;
                            });
                          },
                          icon: const Icon(Icons.add_circle_outline),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // TOTAL (optional)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.grey.shade200,
            child: Text(
              "Total: Rp $total",
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          )
        ],
      ),
    );
  }
}
