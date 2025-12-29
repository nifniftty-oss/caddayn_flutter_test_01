import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'proprovi.dart';

class Prodeta extends StatefulWidget {
  final int id;
  const Prodeta({super.key, required this.id});

  @override
  State<Prodeta> createState() => _ProdetaState();
}

class _ProdetaState extends State<Prodeta> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<ProductProvider>(context, listen: false).fetchProductDetails(widget.id));
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);
    final product = provider.selectedProduct;

    return Scaffold(
      appBar: AppBar(title: const Text("Product Details")),
      body: provider.isLoading || product == null
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Center(child: Image.network(product.image, height: 250)), 
                    const SizedBox(height: 20),
                    Text(product.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)), 
                    const SizedBox(height: 10),
                    Text("\$${product.price}", style: const TextStyle(fontSize: 18, color: Colors.green)), 
                    const SizedBox(height: 20),
                    Text(product.description), 
                  ],
                ),
              ),
            ),
    );
  }
}