import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Definimos un tema base con Material 3 y Google Fonts
    final textTheme = Theme.of(context).textTheme;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Celulares Lara',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF6200EE),
        scaffoldBackgroundColor: const Color(0xFFF1F4F8),
        // Aplicamos Google Fonts a todo el tema de texto
        textTheme: GoogleFonts.latoTextTheme(textTheme).copyWith(
          displayLarge: GoogleFonts.oswald(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white),
          titleMedium: GoogleFonts.roboto(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.black87),
          bodyMedium: GoogleFonts.lato(fontSize: 13, color: Colors.black54),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xFF6200EE),
          elevation: 4,
          titleTextStyle: GoogleFonts.oswald(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: const IconThemeData(color: Colors.white),
        ),
      ),
      home: const CelularesLaraScreen(),
    );
  }
}

class CelularesLaraScreen extends StatelessWidget {
  const CelularesLaraScreen({super.key});

  final List<Map<String, dynamic>> products = const [
    {
      'name': 'Xiaomi Redmi 15c',
      'price': 10500,
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/IAMoviles-UII-Act-5-GridView-2-X-7-Firebase-studio/main/assets/Xiaomi%20Redmi%2015c.JPG',
      'rating': 4
    },
    {
      'name': 'Redmi Note 14',
      'price': 12500,
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/IAMoviles-UII-Act-5-GridView-2-X-7-Firebase-studio/main/assets/Redmi%20Note%2014.JPG',
      'rating': 5
    },
    {
      'name': 'Samsung Galaxy A16',
      'price': 8500,
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/IAMoviles-UII-Act-5-GridView-2-X-7-Firebase-studio/main/assets/Samsung%20Galaxy%20A16.JPG',
      'rating': 3
    },
    {
      'name': 'Realme Note 60',
      'price': 10999,
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/IAMoviles-UII-Act-5-GridView-2-X-7-Firebase-studio/main/assets/Realme%20Note%2060.JPG',
      'rating': 4
    },
    {
      'name': 'Honer X6c',
      'price': 6500,
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/IAMoviles-UII-Act-5-GridView-2-X-7-Firebase-studio/main/assets/Honor%20X6c.JPG',
      'rating': 2
    },
    {
      'name': 'Moto g 06',
      'price': 7000,
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/IAMoviles-UII-Act-5-GridView-2-X-7-Firebase-studio/main/assets/Moto%20g%2006.JPG',
      'rating': 3
    },
    {
      'name': 'Samsung Galaxy A26',
      'price': 9500,
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/IAMoviles-UII-Act-5-GridView-2-X-7-Firebase-studio/main/assets/Samsung%20Galaxy%20A26.JPG',
      'rating': 5
    },
    {
      'name': 'Moto g 15',
      'price': 3000,
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/IAMoviles-UII-Act-5-GridView-2-X-7-Firebase-studio/main/assets/Moto%20g%2015.JPG',
      'rating': 1
    },
    {
      'name': 'Iphone 17',
      'price': 16999,
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/IAMoviles-UII-Act-5-GridView-2-X-7-Firebase-studio/main/assets/Iphone%2017.JPG',
      'rating': 5
    },
    {
      'name': 'Realme 71',
      'price': 8000,
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/IAMoviles-UII-Act-5-GridView-2-X-7-Firebase-studio/main/assets/Realme%2071.JPG',
      'rating': 4
    },
    {
      'name': 'Samsung Galaxy A07',
      'price': 10500,
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/IAMoviles-UII-Act-5-GridView-2-X-7-Firebase-studio/main/assets/Samsung%20Galaxy%20A07.JPG',
      'rating': 3
    },
    {
      'name': 'Oppo A5',
      'price': 3799,
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/IAMoviles-UII-Act-5-GridView-2-X-7-Firebase-studio/main/assets/Oppo%20A5.JPG',
      'rating': 4
    },
    {
      'name': 'Oppo A58',
      'price': 6000,
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/IAMoviles-UII-Act-5-GridView-2-X-7-Firebase-studio/main/assets/Oppo%20A58.JPG',
      'rating': 5
    },
     {
      'name': 'Realme C21Y',
      'price': 1999,
      'image': 'https://raw.githubusercontent.com/sebastianlara0619/IAMoviles-UII-Act-5-GridView-2-X-7-Firebase-studio/main/assets/Realme%20C21Y.JPG',
      'rating': 5
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Celulares Lara'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final item = products[index];
          return ProductCard(
            name: item['name'],
            price: item['price'],
            imageUrl: item['image'],
            rating: item['rating'],
          );
        },
      ),
    );
  }
}

class ProductCard extends StatelessWidget {
  final String name;
  final int price;
  final String imageUrl;
  final int rating;

  const ProductCard({
    super.key,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 3,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Container(
              color: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) =>
                      const Icon(Icons.broken_image_outlined, size: 50, color: Colors.grey),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  name,
                  style: theme.textTheme.titleMedium,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  '\$${price.toString()}',
                  style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(5, (index) {
                    return Icon(
                      index < rating ? Icons.star_rounded : Icons.star_border_rounded,
                      color: Colors.amber,
                      size: 18,
                    );
                  }),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
