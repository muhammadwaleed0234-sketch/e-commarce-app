import 'package:flutter/material.dart';
import 'package:man_app_projectd/shop_screens/tab_bar_screens/kide_screen.dart';
import 'package:man_app_projectd/shop_screens/tab_bar_screens/men_screen.dart';
import 'package:man_app_projectd/shop_screens/tab_bar_screens/women_screen.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';



class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconWidget(icon: Icons.arrow_back_ios_new),
        title: Center(child: TextVidget(text: "Categories",fontsize: 18,)),
        actions: [IconWidget(icon: Icons.search)],
      ),
      body: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            TabBar(tabs: [
              Tab(text: "Women",),
              Tab(text: "Men",),
              Tab(text: "Kids",),

            ]),
            Expanded(child: TabBarView(
                children: [
                  WomenScreen(),
                  MenScreen(),
                  KideScreen()
                ]
            )
            )
          ],
        ),
      ),
    );
  }
}
