import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:uniqloshop/Model/product.dart';

class ProductDetail extends StatefulWidget {
  final Product product;
  const ProductDetail({super.key, required this.product});

  @override
  State<ProductDetail> createState() => _ProductDetailState();
}

class _ProductDetailState extends State<ProductDetail> {
  int qty = 1;
  Product get product => widget.product;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.product.imgLabel)),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Image.asset(widget.product.imageUrl),
              const SizedBox(height: 20),
              Text(
                widget.product.imgLabel,
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8.0),
              Text(
                widget.product.imgdetail,
                style: GoogleFonts.poppins(fontSize: 20),
              ),
              SizedBox(height: 8.0),
              Expanded(
                child: Row(
                  children: [
                    TextButton(
                      onPressed: () {
                        setState(() {
                          if (qty > 1)
                            qty--;
                          else
                            qty = 1;
                        });
                      },
                      child: Text('-'),
                    ),
                    Text(
                      qty.toString(),
                      style: GoogleFonts.poppins(fontSize: 20),
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          qty++;
                        });
                      },
                      child: Text('+'),
                    ),
                    Spacer(),
                    Padding(
                      padding: const EdgeInsets.only(right: 5),
                      child: Text(
                        (qty * widget.product.price).toString(),
                        style: GoogleFonts.poppins(fontSize: 20),
                        textAlign: TextAlign.right,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 20.0),
                      child: Text(
                        "บาท",
                        style: GoogleFonts.poppins(fontSize: 20),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
