import 'package:flutter/material.dart';
import 'package:man_app_projectd/widgets/custom_image.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

import '../catalog_screen.dart';

class WomenScreen extends StatefulWidget {
  const WomenScreen({super.key});

  @override
  State<WomenScreen> createState() => _WomenScreenState();
}

class _WomenScreenState extends State<WomenScreen> {

  List<Map<String, dynamic>>  prodic =[
    {"text": "New","image": "assets/shop_screens/photo1.png",},
    {"text": "Clothes","image": "assets/shop_screens/photo2.png",},
    {"text": "slippers","image": "assets/shop_screens/photo3.png",},
    {"text": "Accesories","image": "assets/shop_screens/photo4.png",},
    {"text": "Shoes","image": "assets/shop_screens/photo6.png",},
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            SizedBox(height: 16),
            Container(
              height: 100,
              width: 343,
              decoration: BoxDecoration(
                color: Color(0xffDB3022),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  SizedBox(height: 20),
                  TextVidget(
                    text: "SUMMER SALES",
                    fontsize: 24,
                    color: Colors.white,
                  ),
                  TextVidget(text: "Up to 50% off", color: Colors.white),
                ],
              ),
            ),
            SizedBox(height: 16),
            Expanded(
              child: SizedBox(
                height: double.infinity,
                width: double.infinity,
                child: ListView.builder(
                  itemCount: prodic.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: InkWell(
                        onTap: (){
                          Navigator.push(context,
                          MaterialPageRoute(builder: (context)=>CatalogScreen())
                          );
                        },
                        child: Container(
                          height: 100,
                          width: 343,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Row(children: [
                            SizedBox(width: 20,),
                            TextVidget(text: prodic[index]['text'],fontsize: 18,),
                          Spacer(),
                            CustomImage(image: prodic[index]['image'],height: 100,width: 171,),
                          ]),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
