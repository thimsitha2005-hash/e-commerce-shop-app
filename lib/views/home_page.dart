import 'package:ecommerce_app/config/app_preference.dart';
import 'package:ecommerce_app/model/category.dart';
import 'package:ecommerce_app/model/products.dart';
import 'package:ecommerce_app/services/product_service.dart';
import 'package:ecommerce_app/views/login_page.dart';
import 'package:ecommerce_app/views/notification_page.dart';
import 'package:flutter/material.dart';
import '../services/notification_service.dart';
import '../widgets/product_items.dart';
import 'category_products_page.dart';
import '../widgets/product_search_delegate.dart';
import '../widgets/banner_slider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  ProductService productService = ProductService();
  List<Product> listProduct = [];
  List<Category> listCategory = [];
  bool isLoading = true;
  String? token ;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    fetchData();
  }

  String? errorMessage;

  Future<void> fetchData() async {
    try {
      final categoriesFuture = productService.getAllCategories();
      final productsFuture = productService.getAllProducts();
      final categories = await categoriesFuture;
      final products = await productsFuture;
      if (!mounted) return;
      setState(() {
        listCategory = categories;
        listProduct = products;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        errorMessage = 'can not get data. try again!';
        isLoading = false;
      });
    }
  }

  Future<void> checkLogin() async {
    //final SharedPreferences prefs = await SharedPreferences.getInstance();
    //token = prefs.getString('access_token');
    // print('token : $token');
    token = await AppPreference.getToken();
  }

  Future<void> logout() async {
    await AppPreference.removeToken();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Logout already'),
        duration: Duration(seconds: 1),
      ),
    );
  }


  Map<String, String> _categoryImages() {
    final map = <String, String>{};
    for (final p in listProduct) {
      map.putIfAbsent(p.category, () => p.thumbnail);
    }
    return map;
  }

  List<Product> get popularProducts =>
      ([...listProduct]..sort((a, b) => b.rating.compareTo(a.rating))).take(10).toList();

  List<Product> get newProducts =>
      ([...listProduct]..sort((a, b) => b.meta.createdAt.compareTo(a.meta.createdAt))).take(10).toList();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text('E-Shop',
          style: TextStyle(
            fontSize: 22,
            fontWeight: .bold,
            color: Colors.red
          ),

        ),

        actions: [
          IconButton(
            onPressed: () {
              showSearch(
                context: context,
                delegate: ProductSearchDelegate(listProduct),
              );
            },
            icon: const Icon(Icons.search),
          ),
          IconButton(
            onPressed: () async {
              await checkLogin();
              if (!context.mounted) return;
              if (token != null && token!.isNotEmpty) {
                Navigator.pushNamed(context, NotificationPage.routeName);
              } else {
                Navigator.pushNamed(context, LoginPage.routeName);
              }
            },
            icon: ListenableBuilder(
              listenable: NotificationService.instance,
              builder: (context, _) {
                final count = NotificationService.instance.unreadCount;
                return Badge(
                  isLabelVisible: count > 0,
                  label: Text(count > 99 ? '99+' : '$count'),
                  backgroundColor: Colors.red,
                  child: const Icon(Icons.notifications_active_sharp),
                );
              },
            ),
          ),
          SizedBox(width: 15,),
          IconButton(
              onPressed: (){
                logout();
                //Navigator.pushNamed(context, LoginPage.routeName);
              },
          icon: Icon(Icons.logout)),
        ],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : errorMessage != null
          ? Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(errorMessage!),
            TextButton(
              onPressed: () {
                setState(() {
                  isLoading = true;
                  errorMessage = null;
                });
                fetchData();
              },
              child: const Text('Try again!'),
            ),
          ],
        ),
      )
          : ListView(
        children: [
          const BannerSlider(),
          _buildTitle('Category'),
          _buildListCategories(context, listCategory, _categoryImages()),
          _buildTitle('Popular Products'),
          _buildListProduct(popularProducts),
          _buildTitle('New Products'),
          _buildListProduct(newProducts),
        ],
      ),
    );
  }
}


// ======= Widget =======
Widget _buildTitle(String title){
  return Row(
    children: [
      SizedBox(width: 15,),
      Text(title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: .bold,
          color: Colors.orangeAccent
        ),
      ),
      Spacer(),
      // Text('See All',
      //   style: TextStyle(
      //     fontSize: 16,
      //   ),
      // ),
      SizedBox(width: 15,)
    ],
  );
}

Widget _buildListCategories(
    BuildContext context,
    List<Category> listCategory,
    Map<String, String> images,
    ) {
  return SizedBox(
    height: 140,
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      itemCount: listCategory.length,
      itemBuilder: (context, index) {
        final c = listCategory[index];
        return _categoryItem(context, c, images[c.slug]);
      },
    ),
  );
}

Widget _categoryItem(BuildContext context, Category data, String? imageUrl) {
  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CategoryProductsPage(category: data),
        ),
      );
    },
    child: SizedBox(
      width: 100,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            margin: const EdgeInsets.only(right: 15, left: 15, top: 4, bottom: 8),
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.white,
              boxShadow: [BoxShadow(blurRadius: 3, color: Colors.grey.shade800)],
            ),
            child: Center(
              child: imageUrl == null
                  ? Image.asset('assets/images/no_image.png',
                  width: 70, height: 70, fit: BoxFit.contain)
                  : Image.network(
                imageUrl,
                width: 70,
                height: 70,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stack) => Image.asset(
                  'assets/images/no_image.png',
                  width: 70,
                  height: 70,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              data.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildListProduct(List<Product> listData){
  return SizedBox(
    height: 210,
    child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: listData.length,
        itemBuilder: (context, index) {
          return Container(
              width: 180,
              margin: EdgeInsets.all(10),
              child: ProductItem(context,listData[index])
          );
        }
    ),
  );
}

