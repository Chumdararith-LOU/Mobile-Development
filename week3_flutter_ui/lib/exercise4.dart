import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter UI Lab',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5E65EF)),
        useMaterial3: true,
      ),
      home: Scaffold(
        backgroundColor: const Color(0xFFF6F6F6),
        appBar: AppBar(
          backgroundColor: const Color(0xFF5E65EF),
          elevation: 0,
          title: Row(
            children: [
              Icon(Icons.shopping_cart_outlined, color: Colors.white.withOpacity(0.8)),
              const SizedBox(width: 12),
              const Text(
                'Shop',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 22,
                ),
              ),
            ],
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.all(20.0),
          children: const [
            ProductCardWidget(
              imageUrl: 'https://cdn-icons-png.flaticon.com/512/2058/2058142.png', 
              name: 'Wireless Speaker',
              description: 'Bluetooth 5.0',
              priceWhole: '49',
              priceFraction: '99',
              topBackgroundColor: Color(0xFFF2B8B5),
            ),
            SizedBox(height: 24),
            ProductCardWidget(
              imageUrl: 'https://cdn-icons-png.flaticon.com/512/2353/2353209.png', // Transparent headphones placeholder
              name: 'Headphones Pro',
              description: 'Noise Cancelling',
              priceWhole: '89',
              priceFraction: '99',
              topBackgroundColor: Color(0xFFA6C4F4),
            ),
          ],
        ),
      ),
    );
  }
}

class ProductCardWidget extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String description;
  final String priceWhole;
  final String priceFraction;
  final Color topBackgroundColor;

  const ProductCardWidget({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.description,
    required this.priceWhole,
    required this.priceFraction,
    required this.topBackgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shadowColor: Colors.black12,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 160,
            width: double.infinity,
            color: topBackgroundColor,
            child: Center(
              child: Image.network(
                imageUrl,
                height: 90,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) => Icon(
                  Icons.image_not_supported, 
                  size: 50, 
                  color: Colors.black.withOpacity(0.2)
                ),
              ),
            ),
          ),
          
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF333333),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          description,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    
                    // Formatted Price ($ large, .99 small)
                    RichText(
                      text: TextSpan(
                        style: const TextStyle(
                          color: Color(0xFF389B5D), // Green price color
                          fontWeight: FontWeight.bold,
                        ),
                        children: [
                          TextSpan(
                            text: '\$$priceWhole',
                            style: const TextStyle(fontSize: 22),
                          ),
                          TextSpan(
                            text: '.$priceFraction',
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF5E65EF), 
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.shopping_cart_outlined, 
                          size: 18, 
                          color: Colors.white.withOpacity(0.7)
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Add to Cart',
                          style: TextStyle(
                            fontSize: 16, 
                            fontWeight: FontWeight.bold
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}