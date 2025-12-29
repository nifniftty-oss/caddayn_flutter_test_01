import 'package:flutter/material.dart';
import 'package:flutter_application_312345/prodetail.dart';
import 'package:flutter_application_312345/proprovi.dart' ;
import 'package:provider/provider.dart';

class prolist extends StatefulWidget {
  const prolist({super.key});

  @override
  State<prolist> createState() => _prolistState();
}
class _prolistState extends State<prolist> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
      Provider.of<ProductProvider>(context, listen: false).fetchProducts()
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProductProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Products")),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: provider.products.length,
              itemBuilder: (context, index) {
                final product = provider.products[index];

                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => Prodeta(id: product.id),
                      ),
                    );
                  },
                  child: Card( 
                    color: Colors.grey,
                    elevation: 0,
                    margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    child: ListTile(
                      leading: Image.network(
                        product.image,
                        width: 50,
                        height: 50,
                        fit: BoxFit.cover,
                      ),
                      title: Text(
                        product.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis, 
                      ),
                      subtitle: Text("\$${product.price}"),
                    ),
                  ),
                );
              },
            ),
    );
  }
}