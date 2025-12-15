import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:uniqloshop/Model/product.dart';
import 'package:uniqloshop/product-detail.dart';

void main() {
  runApp(const UniqloShop());
}

class UniqloShop extends StatelessWidget {
  const UniqloShop({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Uniqlo shop'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title, style: TextStyle(color: Colors.white)),
        backgroundColor: const Color.fromARGB(255, 151, 17, 17),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Container(
          child: ListView.builder(
            itemBuilder: (BuildContext context, int index) {
              return GestureDetector(
                onTap: () {
                  print('You tapped on ${Product.samples[index].imgLabel}');
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return ProductDetail(product: Product.samples[index]);
                      },
                    ),
                  );
                },
                child: buildRecipeCard(Product.samples[index]),
              );
            },
            itemCount: Product.samples.length,
          ),
        ),
      ),
    );
  }
}

Widget buildRecipeCard(Product product) {
  return Card(
    elevation: 2.0,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: <Widget>[
          Text(
            product.imgLabel,
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8.0),
          Image(image: AssetImage(product.imageUrl)),
          SizedBox(height: 14.0),
        ],
      ),
    ),
  );
}
