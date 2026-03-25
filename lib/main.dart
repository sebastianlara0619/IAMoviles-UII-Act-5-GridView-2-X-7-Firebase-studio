import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Celulares Lara',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        useMaterial3: true,
      ),
      home: const CelularesLaraScreen(),
    );
  }
}

class CelularesLaraScreen extends StatelessWidget {
  const CelularesLaraScreen({super.key});

  // --- LISTA DE PRODUCTOS ACTUALIZADA ---
  final List<Map<String, dynamic>> products = const [
    {
      'name': 'Xiaomi Redmi 15c',
      'price': '10,500',
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/Imagenes-Telefonos/refs/heads/main/Xiaomi%20Redmi%2015c.JPG'
    },
    {
      'name': 'Redmi Note 14',
      'price': '12,500',
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/Imagenes-Telefonos/refs/heads/main/Redmi%20Note%2014.JPG'
    },
    {
      'name': 'Samsung Galaxy A16',
      'price': '8,500',
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/Imagenes-Telefonos/refs/heads/main/Samsung%20Galaxy%20A16.JPG'
    },
    {
      'name': 'Realme Note 60',
      'price': '10,999',
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/Imagenes-Telefonos/refs/heads/main/Realme%20Note%2060.JPG'
    },
    {
      'name': 'Honer X6c',
      'price': '6,500',
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/Imagenes-Telefonos/refs/heads/main/Honor%20X6c.JPG'
    },
    {
      'name': 'Moto g 06',
      'price': '7,000',
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/Imagenes-Telefonos/refs/heads/main/Moto%20g%2006.JPG'
    },
    {
      'name': 'Samsung Galaxy A26',
      'price': '9,500',
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/Imagenes-Telefonos/refs/heads/main/Samsung%20Galaxy%20A26.JPG'
    },
    {
      'name': 'Moto g 15',
      'price': '3,000',
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/Imagenes-Telefonos/refs/heads/main/Moto%20g%2015.JPG'
    },
    {
      'name': 'Iphone 17',
      'price': '16,999',
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/Imagenes-Telefonos/refs/heads/main/Iphone%2017.JPG'
    },
    {
      'name': 'Realme 71',
      'price': '8,000',
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/Imagenes-Telefonos/refs/heads/main/Realme%2071.JPG'
    },
    {
      'name': 'Samsung Galaxy A07',
      'price': '10,500',
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/Imagenes-Telefonos/refs/heads/main/Samsung%20Galaxy%20A07.JPG'
    },
    {
      'name': 'Oppo A5',
      'price': '3,799',
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/Imagenes-Telefonos/refs/heads/main/Oppo%20A5.JPG'
    },
    {
      'name': 'Oppo A58',
      'price': '6,000',
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/Imagenes-Telefonos/refs/heads/main/Oppo%20A58.JPG'
    },
    {
      'name': 'Realme C21Y',
      'price': '1,999',
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/Imagenes-Telefonos/refs/heads/main/Realme%20C21Y.JPG'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F4F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF6200EE),
        elevation: 2,
        title: const Text(
          'Celulares Lara',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75, // Ajuste para que quepa imagen + texto + estrellas
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final item = products[index];
          return Card(
            elevation: 0,
            color: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Image.network(
                      item['image'],
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.image_not_supported, size: 40, color: Colors.grey),
                    ),
                  ),
                ),
                Text(
                  item['name'],
                  style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
                  textAlign: TextAlign.center,
                ),
                Text(
                  '\$${item['price']}',
                  style: const TextStyle(
                    color: Color(0xFF57636C),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.only(bottom: 8.0, top: 4.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      Icon(Icons.star, color: Colors.amber, size: 16),
                      Icon(Icons.star, color: Colors.amber, size: 16),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}