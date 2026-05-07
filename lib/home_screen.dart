import 'package:enayah_project/core/utils/widgets/bottomnavigationbar_widget.dart';
import 'package:enayah_project/core/utils/widgets/test.dart';
import 'package:enayah_project/features/cart/screens/cart_screen.dart';
import 'package:enayah_project/features/orders/screens/order_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  List<Widget> get pages => [
          MenuScreen(),
          OrderScreen(),
          CartScreen(),
          OrderScreen(),
        
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      //drawer: DrawerWidget(),
      body: pages[currentIndex],
      bottomNavigationBar: BottomnavigationbarWidget(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
