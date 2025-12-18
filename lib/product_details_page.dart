import "package:flutter/material.dart";
import "package:provider/provider.dart";
import "package:shop_app/Providers/cart_provider.dart";

class ProductDeatailsPage extends StatefulWidget {
  final Map<String, Object> product;
  const ProductDeatailsPage({super.key, required this.product});

  @override
  State<ProductDeatailsPage> createState() => _ProductDeatailsPageState();
}

class _ProductDeatailsPageState extends State<ProductDeatailsPage> {
  late List<int> sizes;
  late int selectedSize;
  @override
  void initState() {
    super.initState();
    sizes = (widget.product['Sizes']) as List<int>;
    selectedSize = sizes[0];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Details")),
      body: Column(
        children: [
          Text(
            widget.product["title"] as String,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          Spacer(),
          Image.asset(widget.product["imageURL"] as String),
          Spacer(flex: 2),
          Container(
            height: 250,
            decoration: BoxDecoration(
              color: Color.fromRGBO(245, 247, 249, 1),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "\$${widget.product["price"]}",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 20),
                SizedBox(
                  height: 50,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: sizes.length,
                    itemBuilder: (context, index) {
                      final size = sizes[index];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedSize = size;
                            });
                          },
                          child: Chip(
                            label: Text(size.toString()),
                            backgroundColor: selectedSize == size
                                ? Colors.blue[100]
                                : null,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: ElevatedButton(
                    onPressed: () {
                      if (selectedSize != 0) {
                        Provider.of<CartProvider>(
                          context,
                          listen: false,
                        ).addCartProduct({
                          'id': widget.product['id'],
                          'title': widget.product['title'],
                          'company': widget.product['company'],
                          'price': widget.product['price'],
                          'size': selectedSize,
                          'imageURL': widget.product['imageURL'],
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Product Successfully Added to Cart"),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Please Select a Size!")),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      minimumSize: Size(double.infinity, 50),
                    ),
                    child: Text(
                      "Add To Cart",
                      style: TextStyle(color: Colors.black, fontSize: 16),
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
