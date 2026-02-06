import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Food Order App",
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.orange,
      ),
      home: const FoodHomePage(),
    );
  }
}

class Food {
  final String name;
  final int price;
  int qty;

  Food(this.name, this.price, this.qty);
}

class FoodHomePage extends StatefulWidget {
  const FoodHomePage({super.key});

  @override
  State<FoodHomePage> createState() => _FoodHomePageState();
}

class _FoodHomePageState extends State<FoodHomePage> {
  final List<Food> foods = [
    Food("Nasi Goreng", 18000, 0),
    Food("Ayam Geprek", 22000, 0),
    Food("Mie Ayam", 15000, 0),
    Food("Es Teh Manis", 5000, 0),
  ];

  int get total {
    int sum = 0;
    for (var item in foods) {
      sum += item.price * item.qty;
    }
    return sum;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Food Order"),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: foods.length,
        itemBuilder: (context, index) {
          final f = foods[index];

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.orange.shade200,
                child: Text(f.name[0]),
              ),
              title: Text(f.name),
              subtitle: Text("Rp ${f.price}"),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.remove_circle_outline),
                    onPressed: () {
                      setState(() {
                        if (f.qty > 0) f.qty--;
                      });
                    },
                  ),
                  Text(
                    "${f.qty}",
                    style: const TextStyle(fontSize: 18),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_circle_outline),
                    onPressed: () {
                      setState(() {
                        f.qty++;
                      });
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),

      // ======== BOTTOM TOTAL ========
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        height: 90,
        decoration: BoxDecoration(
          color: Colors.orange.shade50,
          boxShadow: [
            BoxShadow(
              blurRadius: 5,
              color: Colors.black.withOpacity(0.1),
            )
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Total",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              "Rp $total",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
