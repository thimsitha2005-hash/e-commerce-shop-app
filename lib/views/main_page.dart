import 'package:ecommerce_app/config/app_preference.dart';
import 'package:ecommerce_app/views/login_page.dart';
import 'package:ecommerce_app/views/all_products_page.dart';
import 'package:ecommerce_app/views/cart_page.dart';
import 'package:ecommerce_app/views/favorite_page.dart';
import 'package:ecommerce_app/views/home_page.dart';
import 'package:ecommerce_app/views/profile_page.dart';
import 'package:flutter/material.dart';

import '../services/cart_service.dart';
import '../services/favorite_service.dart';


class MainPage extends StatefulWidget {
  static const routeName = '/';
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int index = 0;

  var pages = [
    HomePage(),
    AllProductsPage(),
    CartPage(),
    FavoritePage(),
    ProfilePage(),
  ];

  String? token;
  Future<void> getToken() async {
    token = await AppPreference.getToken();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
          unselectedItemColor: Colors.grey,
          selectedItemColor: Colors.red,
          showUnselectedLabels: true,
          currentIndex: index,

          onTap: (int currentIndex) async {
            print('Token : ${token}');
            token = await AppPreference.getToken();
            bool isLogin = ((currentIndex == 2 || currentIndex == 3 || currentIndex == 4));

            if(isLogin && (token == null || token!.isEmpty)){
              Navigator.pushNamed(context, LoginPage.routeName);
            }else{
              setState(() {
                index = currentIndex;
              });
            }
          },
          items: [
            BottomNavigationBarItem(
                icon: Icon(Icons.home_filled),
                label: 'Home'
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.category),
                label: 'Product'
            ),
            BottomNavigationBarItem(
              label: 'Cart',
              icon: _cartIcon(Icons.shopping_cart_outlined),
              activeIcon: _cartIcon(Icons.shopping_cart),
            ),
            BottomNavigationBarItem(
              label: 'Favorite',
              icon: _favoriteIcon(Icons.favorite_border),
              activeIcon: _favoriteIcon(Icons.favorite),
            ),
            BottomNavigationBarItem(
                icon: Icon(Icons.person),
                label: 'Profile'
            ),
          ]
      ),
    );
  }
}


// === Widget ===
Widget _favoriteIcon(IconData icon) {
  return ListenableBuilder(
    listenable: FavoriteService.instance,
    builder: (context, _) {
      final count = FavoriteService.instance.count;
      return Badge(
        isLabelVisible: count > 0,
        label: Text('$count'),
        backgroundColor: Colors.red,
        child: Icon(icon),
      );
    },
  );
}

Widget _cartIcon(IconData icon) {
  return ListenableBuilder(
    listenable: CartService.instance,
    builder: (context, _) {
      final count = CartService.instance.count;
      return Badge(
        isLabelVisible: count > 0,
        label: Text(count > 99 ? '99+' : '$count'),
        backgroundColor: Colors.red,
        child: Icon(icon),
      );
    },
  );
}