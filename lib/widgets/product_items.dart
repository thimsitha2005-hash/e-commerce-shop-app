import 'package:ecommerce_app/model/products.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../services/cart_service.dart';
import 'favorite_button.dart';


import '../views/detail_page.dart';

Widget ProductItem(BuildContext context,Product product){
  return GestureDetector(
    onTap: (){
      Navigator.pushNamed(
          context,
          DetailPage.routeName,
          arguments: product
      );
    },
    child: Container(
      // width: 160,
      clipBehavior: Clip.hardEdge,
      // margin: EdgeInsets.all(10),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.grey,
                blurRadius: 3
            )
          ]
      ),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: .start,
            children: [
              Image.network(
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
                '${product.images[0]}',
                errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
                  // Return a fallback widget when the image fails to load
                  return Image.asset(
                      height: 100,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      'assets/images/no_image.png'
                  );
                },
              ),
              SizedBox(height: 8,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  maxLines: 1,
                  '${product.title}',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 16,fontWeight: .bold),
                ),
              ),
              SizedBox(height: 4,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  maxLines: 1,
                  '${product.category}',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12,),
                ),
              ),
              SizedBox(height: 4,),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text('\$${product.price}',
                  style: TextStyle(fontSize: 16,fontWeight: .bold,color: Colors.red),
                ),
              ),
            ],
          ),
          Positioned(
            top: 6,
            right: 6,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white70,
                shape: BoxShape.circle,
              ),
              child: FavoriteButton(productId: product.id, size: 20),
            ),
          ),
          Positioned(
            bottom: 10,
            right: 10,
            child: GestureDetector(
              onTap: () {
                CartService.instance.add(product.id);
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Added to cart'),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Icon(Icons.add_shopping_cart, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
