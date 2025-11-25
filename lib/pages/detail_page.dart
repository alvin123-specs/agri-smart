import 'package:flutter/material.dart';
import 'package:magrismart/service/widget_support.dart';


class DetailPage extends StatefulWidget {
  String image, name, price, description;
  bool isWeightBased;
  double pricePerKilo;

  DetailPage({
    super.key,
    required this.image,
    required this.name,
    required this.price,
    required this.description,
    this.isWeightBased = true,
    this.pricePerKilo = 0.0,
  });

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  double _weight = 1.0; // Default weight in kilos

  void _incrementWeight() {
    setState(() {
      _weight += 0.5;
    });
  }

  void _decrementWeight() {
    if (_weight > 0.5) {
      setState(() {
        _weight -= 0.5;
      });
    }
  }

  // Calculate total price based on weight only
  double get totalPrice {
    return _weight * widget.pricePerKilo;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.only(top: 20.0, left: 20.0, right: 20.0, bottom: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Back button
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1B5E20),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Icon(
                      Icons.arrow_back,
                      size: 30.0,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 20.0),

                // Product image - Reduced height
                Center(
                  child: Image.asset(
                    widget.image,
                    height: MediaQuery.of(context).size.height / 4,
                    fit: BoxFit.contain,
                  ),
                ),

                const SizedBox(height: 20.0),

                // Product name
                Text(
                  widget.name,
                  style: AppWidget.headlineTextFieldStyle(),
                ),

                const SizedBox(height: 10.0),

                // Product price per kilo
                Text(
                  "₱${widget.pricePerKilo.toStringAsFixed(2)} per kilo",
                  style: AppWidget.priceTextFeildStle(),
                ),

                const SizedBox(height: 15.0),

                // Product description
                Padding(
                  padding: const EdgeInsets.only(right: 10.0),
                  child: Text(
                    widget.description,
                    style: AppWidget.SimpleTextFieldStyle(),
                  ),
                ),

                const SizedBox(height: 25.0),

                // Weight selection
                Text(
                  "Select Weight (Kilo/s)",
                  style: AppWidget.headlineTextFieldStyle(),
                ),
                const SizedBox(height: 15.0),

                // Weight selector
                Container(
                  padding: const EdgeInsets.all(15.0),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: const Color(0xFF1B5E20)), // Fixed: Using solid color instead of Colors.green[100]!
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: _decrementWeight,
                        child: Material(
                          elevation: 3.0,
                          borderRadius: BorderRadius.circular(30),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1B5E20),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: const Icon(
                              Icons.remove,
                              color: Colors.white,
                              size: 25.0,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 25.0),
                      Column(
                        children: [
                          Text(
                            _weight.toStringAsFixed(1),
                            style: const TextStyle(
                              fontSize: 24.0,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1B5E20),
                            ),
                          ),
                          Text(
                            "kilograms",
                            style: AppWidget.SimpleTextFieldStyle(),
                          ),
                        ],
                      ),
                      const SizedBox(width: 25.0),
                      GestureDetector(
                        onTap: _incrementWeight,
                        child: Material(
                          elevation: 3.0,
                          borderRadius: BorderRadius.circular(30),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1B5E20),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: const Icon(
                              Icons.add,
                              color: Colors.white,
                              size: 25.0,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25.0),

                // Price breakdown
                Container(
                  padding: const EdgeInsets.all(16.0),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFF1B5E20)), // Fixed: Using solid color instead of Colors.green[300]!
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Price per kilo:",
                            style: AppWidget.SimpleTextFieldStyle(),
                          ),
                          Text(
                            "₱${widget.pricePerKilo.toStringAsFixed(2)}",
                            style: AppWidget.SimpleTextFieldStyle(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Weight:",
                            style: AppWidget.SimpleTextFieldStyle(),
                          ),
                          Text(
                            "${_weight.toStringAsFixed(1)} kg",
                            style: AppWidget.SimpleTextFieldStyle(),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Divider(),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Total Price:",
                            style: TextStyle(
                              fontSize: 18.0,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1B5E20),
                            ),
                          ),
                          Text(
                            "₱${totalPrice.toStringAsFixed(2)}",
                            style: const TextStyle(
                              fontSize: 18.0,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1B5E20),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25.0),

                // Order button
                Center(
                  child: Material(
                    elevation: 5.0,
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                      height: 55.0,
                      width: 250,
                      decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(30)
                      ),
                      child: Center(
                        child: Text(
                          "Order Now - ₱${totalPrice.toStringAsFixed(2)}",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20.0),
              ],
            ),
          ),
        ),
      ),
    );
  }
}