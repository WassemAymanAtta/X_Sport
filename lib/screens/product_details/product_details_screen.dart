import 'package:flutter/material.dart';
import 'package:x_sport/models/product_model.dart';
import 'package:x_sport/widgets/product_card.dart';

class ProductDetailsScreen extends StatelessWidget{
  final ProductModel product;
const  ProductDetailsScreen({
    super.key,
    required this.product});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Details"),
        centerTitle: true,
      ),
      body: ProductCard(subtitle: "", imageUrl: imageUrl, price: price, title: title,description: description)
    );
  }
}