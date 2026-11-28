import 'package:flutter/material.dart';
import 'package:flutter_application_1/data/model/repo/product_repo_test.dart';
import 'package:flutter_application_1/gen/assets.gen.dart';
import 'package:flutter_application_1/screens/mainscreen/basket_screen.dart';
import 'package:flutter_application_1/screens/mainscreen/homescreen.dart';
import 'package:flutter_application_1/screens/mainscreen/profile_screen.dart';
import 'package:flutter_application_1/widget/button_nav_item.dart';

class Screenindex {
  Screenindex._();
  static const home = 0;
  static const basket = 1;
  static const profile = 2;
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

List<int> routeHistory = [Screenindex.home];

int selectedindex = Screenindex.home;

final GlobalKey<NavigatorState> _homekey = GlobalKey();
final GlobalKey<NavigatorState> _basketkey = GlobalKey();
final GlobalKey<NavigatorState> _profilekey = GlobalKey();

final map = {
  Screenindex.home: _homekey,
  Screenindex.basket: _basketkey,
  Screenindex.profile: _profilekey,
};

class _MainScreenState extends State<MainScreen> {
  @override
  void initState() {
    super.initState();
    ProductRepoTest().getproductsorted();
  }

  Future _onPopInvokedWithResult(bool didPop, dynamic result) async {
    if (map[selectedindex]!.currentState!.canPop()) {
      map[selectedindex]!.currentState!.pop();
    } else if (routeHistory.length > 1) {
      setState(() {
        routeHistory.removeLast();
        selectedindex = routeHistory.last;
      });
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    double btnnavheight = size.height * .1;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: _onPopInvokedWithResult,
      child: Scaffold(
        body: SafeArea(
          child: Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                bottom: btnnavheight,
                child: IndexedStack(
                  index: selectedindex,
                  children: [
                    Navigator(
                      key: _homekey,
                      onGenerateRoute: (settings) =>
                          MaterialPageRoute(builder: (context) => HomeScreen()),
                    ),
                    Navigator(
                      key: _basketkey,
                      onGenerateRoute: (settings) => MaterialPageRoute(
                        builder: (context) => BasketScreen(),
                      ),
                    ),
                    Navigator(
                      key: _profilekey,
                      onGenerateRoute: (settings) => MaterialPageRoute(
                        builder: (context) => ProfileScreen(),
                      ),
                    ),
                  ],
                ),
              ),

              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  color: Colors.white38,
                  height: btnnavheight,
                  width: double.infinity,

                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      BtmNavItem(
                        iconpath: Assets.svg.user,
                        texticon: "پروفایل",
                        isactive: selectedindex == Screenindex.profile,
                        ontab: () =>
                            ontabselectindex(index: Screenindex.profile),
                      ),
                      BtmNavItem(
                        iconpath: Assets.svg.cart,
                        texticon: "سبدخرید",
                        isactive: selectedindex == Screenindex.basket,
                        ontab: () =>
                            ontabselectindex(index: Screenindex.basket),
                      ),
                      BtmNavItem(
                        iconpath: Assets.svg.home,
                        texticon: "خانه",
                        isactive: selectedindex == Screenindex.home,
                        ontab: () => ontabselectindex(index: Screenindex.home),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  ontabselectindex({required index}) {
    setState(() {
      selectedindex = index;
      routeHistory.add(selectedindex);
    });
  }
}
