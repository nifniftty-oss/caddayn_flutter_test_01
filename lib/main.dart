import 'package:flutter/material.dart';
import 'package:flutter_application_312345/prodectlist.dart';
import 'package:flutter_application_312345/proprovi.dart';
import 'package:provider/provider.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => ProductProvider(),
//       child: MaterialApp(
//         debugShowCheckedModeBanner: false,
//         home: prolist(),
//       ),
//     );
//   }

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ProductProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false, 
        title: 'Caddayn Product App',
        home: const prolist(),
      ),
    ),
  );
}

