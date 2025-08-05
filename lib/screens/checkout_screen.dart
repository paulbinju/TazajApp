import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/product.dart';
import '../data/sample_products.dart';
import 'product_listing_screen.dart'; // Added import for ProductListingScreen

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key, required this.products});
  final List<Product> products;

  @override
  Widget build(BuildContext context) {
    // Custom product list for apple, banana, carrot, cucumber
    final List<_CartProduct> cartProducts = [
      _CartProduct(
        image: 'assets/images/tomato.png',
        titleLine1: 'Juicy Tomato -',
        titleLine2: 'Local 500g',
        price: 'BHD 0.525',
        quantity: 1,
      ),
      _CartProduct(
        image: 'assets/images/banana.png',
        titleLine1: 'Sweet Banana -',
        titleLine2: 'Ecuador 500g',
        price: 'BHD 0.525',
        quantity: 1,
      ),
      _CartProduct(
        image: 'assets/images/carrot.png',
        titleLine1: 'Fresh Carrot -',
        titleLine2: 'Australia 500g',
        price: 'BHD 0.525',
        quantity: 1,
      ),
      _CartProduct(
        image: 'assets/images/cucumber.png',
        titleLine1: 'Crisp Cucumber -',
        titleLine2: 'Local 500g',
        price: 'BHD 0.525',
        quantity: 1,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Custom Header
          Padding(
            padding: const EdgeInsets.only(top: 40, left: 16, right: 16, bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.black, width: 1.2),
                    ),
                    child: Icon(Icons.arrow_back, color: Colors.black, size: 18),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('CART',
                        style: GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: Colors.black,
                        ),
                      ),
                      Text('Tazaj Fruits & Vegetables',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ),
                Stack(
                  alignment: Alignment.topRight,
                  children: [
                    Container(
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.black, width: 1.2),
                      ),
                      child: Icon(Icons.shopping_bag_outlined, color: Colors.black, size: 18),
                    ),
                    Positioned(
                      right: 2,
                      top: 2,
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text('5',
                          style: GoogleFonts.poppins(
                            fontSize: 11,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Horizontal line
          Container(
            margin: EdgeInsets.symmetric(horizontal: 0),
            height: 1,
            color: Colors.grey[300],
          ),
          // Product List
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.all(16),
              itemCount: cartProducts.length,
              separatorBuilder: (_, __) => Column(
                children: [
                  SizedBox(height: 0),
                  Container(height: 1, color: Colors.grey[300]),
                ],
              ),
              itemBuilder: (context, index) {
                final item = cartProducts[index];
                return Padding(
                  padding: const EdgeInsets.only(top: 10.0, bottom: 10.0),
                  child: _CartProductRow(item: item, imageSize: 87.4),
                );
              },
            ),
          ),
          // Special requests section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Special requests',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: Colors.grey[900],
                  ),
                ),
                SizedBox(height: 10),
                Row(
                  children: [
                    Icon(Icons.comment, color: Colors.grey[600], size: 20),
                    SizedBox(width: 8),
                    Text('Any Special requests?',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Payment Summary
          Padding(
            padding: const EdgeInsets.only(left: 20, right: 20, top: 30, bottom: 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Payment Summary',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: Colors.grey[900],
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: Text('Cart total', style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700]))),
                    Text('BHD 5.662', style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[900])),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: Text('Delivery fee', style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700]))),
                    Text('BHD 0.000', style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[900])),
                  ],
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(child: Text('Service fee', style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[700]))),
                    Text('BHD 0.100', style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[900])),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: Text('Total amount', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey[900]))),
                    Text('BHD 5.762', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey[900])),
                  ],
                ),
              ],
            ),
          ),
          // Action buttons
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => ProductListingScreen()),
                        (route) => false,
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.black,
                      side: BorderSide(color: Colors.black),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text('Add items', style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w500)),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF27C96C),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text('Checkout', style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w500)),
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

class _CartProduct {
  final String image;
  final String titleLine1;
  final String titleLine2;
  final String price;
  final int quantity;
  _CartProduct({required this.image, required this.titleLine1, required this.titleLine2, required this.price, required this.quantity});
}

class _CartProductRow extends StatelessWidget {
  final _CartProduct item;
  final double imageSize;
  const _CartProductRow({required this.item, this.imageSize = 66});

  @override
  Widget build(BuildContext context) {
    const customGray = Color(0xFF707070);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Image with rounded #f2f2f2 background
        Container(
          width: imageSize,
          height: imageSize,
          decoration: BoxDecoration(
            color: Color(0xFFF2F2F2),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(item.image, fit: BoxFit.contain, width: imageSize - 16, height: imageSize - 16),
          ),
        ),
        SizedBox(width: 16),
        // Title and controls
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.titleLine1,
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: customGray,
                          ),
                        ),
                        Text(item.titleLine2,
                          style: GoogleFonts.poppins(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: customGray,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Minus, number, plus
                  Row(
                    children: [
                      _PlainIconButton(
                        icon: Icons.remove,
                        color: Colors.red,
                        size: 18,
                        onTap: () {},
                      ),
                      SizedBox(width: 6),
                      Text(
                        '${item.quantity}',
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[900],
                        ),
                      ),
                      SizedBox(width: 6),
                      _PlainIconButton(
                        icon: Icons.add,
                        color: Colors.red,
                        size: 18,
                        onTap: () {},
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 8),
              SizedBox(height: 10),
              Text(item.price,
                style: GoogleFonts.poppins(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: customGray,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RoundIconButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  final double size;
  final double iconSize;
  const _RoundIconButton({required this.icon, required this.color, required this.onTap, this.size = 36, this.iconSize = 20});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: Colors.white,
          size: iconSize,
        ),
      ),
    );
  }
}

class _PlainIconButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  final VoidCallback onTap;
  const _PlainIconButton({required this.icon, required this.color, required this.size, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Icon(
        icon,
        color: color,
        size: size,
      ),
    );
  }
} 