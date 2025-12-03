import 'package:app_web/views/side_bar_sceens/buyers_screen.dart';
import 'package:app_web/views/side_bar_sceens/category_screen.dart';
import 'package:app_web/views/side_bar_sceens/orders_screen.dart';
import 'package:app_web/views/side_bar_sceens/products_screen.dart';
import 'package:app_web/views/side_bar_sceens/upload_banner_screen.dart';
import 'package:app_web/views/side_bar_sceens/vendors_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_admin_scaffold/admin_scaffold.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  Widget _selectedScreen = UploadBannerScreen();

  screenSelector(item){
    switch (item.route) {
      case VendorsScreen.id:
        setState(() {
          _selectedScreen = const VendorsScreen();
        });
        break;
      case BuyersScreen.id:
        setState(() {
          _selectedScreen = const BuyersScreen();
        });
        break;
      case OrdersScreen.id:
        setState(() {
          _selectedScreen = const OrdersScreen();
        });
        break;
      case CategoryScreen.id:
        setState(() {
          _selectedScreen = const CategoryScreen();
        });
        break;
      case UploadBannerScreen.id:
        setState(() {
          _selectedScreen = const UploadBannerScreen();
        });
        break;
      case ProductScreen.id:
        setState(() {
          _selectedScreen = const ProductScreen();
        });
        break;
    }
  }
  @override
  Widget build(BuildContext context) {
    return AdminScaffold(
      appBar: AppBar(
        title: const Text("Management"),
        backgroundColor: Colors.blue,
      ),
      sideBar: SideBar(
        header: Container(
          decoration: BoxDecoration(
            color: Colors.blueGrey.shade300,
        ),
          height: 50,
          width:double.infinity,
          child: Center(
            child: Text(
              "Multi Vendor Admin",
              style: TextStyle(color: Colors.white,
               fontSize: 16,
               fontWeight: FontWeight.bold,
               letterSpacing: 1.7),
            ),
          ),
        ),
        items: const [
          AdminMenuItem(
            title: "Vendors",
            route: VendorsScreen.id,
            icon: CupertinoIcons.person_3,
          ),
          AdminMenuItem(
            title: "Buyers",
            route: BuyersScreen.id,
            icon: CupertinoIcons.person,
          ),
          AdminMenuItem(
            title: "Orders",
            route: OrdersScreen.id,
            icon: CupertinoIcons.shopping_cart,
          ),
          AdminMenuItem(
            title: "Categories",
            route: CategoryScreen.id,
            icon: Icons.category,
          ),
          AdminMenuItem(
            title: "Upload Banners",
            route: UploadBannerScreen.id,
            icon: Icons.upload,
          ),
          AdminMenuItem(
            title: "Products",
            route: ProductScreen.id,
            icon: Icons.shopping_bag,
          ),
        ],
        onSelected: (item){
          screenSelector(item);
        },
        selectedRoute: '',
      ),
      body: _selectedScreen,
      );
  }
}