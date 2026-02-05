import 'package:flutter/material.dart';
import 'package:man_app_projectd/widgets/custom_contunair.dart';
import 'package:man_app_projectd/widgets/custom_elevated.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

import 'filters_brand_screen.dart';

class FiltersScreen extends StatefulWidget {
  const FiltersScreen({super.key});

  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconWidget(icon: Icons.arrow_back_ios_new),
        title: Center(child: TextVidget(text: "Filters", fontsize: 18)),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextVidget(text: "Price range", fontsize: 16),
            SizedBox(height: 30),
            SizedBox(
              height: 40,
              width: 343,
              child: Center(
                child: Column(
                  children: [
                    Row(
                      children: [
                        TextVidget(text: "\$78"),
                        Spacer(),
                        TextVidget(text: "\$143"),
                      ],
                    ),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          height: 4,
                          width: 343,
                          color: Colors.grey,
                          child: Center(
                            child: Container(
                              height: 4,
                              width: 120,
                              color: Colors.red,
                            ),
                          ),
                        ),
                        Positioned(
                          left: 100,
                          top: -9,
                          child: Container(
                            height: 22,
                            width: 22,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                        ),
                        Positioned(
                          right: 100,
                          top: -9,
                          child: Container(
                            height: 22,
                            width: 22,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 38),
            TextVidget(text: "Colors", fontsize: 16),
            Container(
              height: 92,
              width: double.infinity,
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Stack(
                    children: [
                      Container(
                        height: 44,
                        width: 44,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(50),
                          border: Border.all(color: Colors.red),
                        ),
                        child: Positioned(
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: Container(
                              height: 25,
                              width: 25,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(40),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: Color(0xffF6F6F6),
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: Color(0xffB82222),
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: Color(0xffBEA9A9),
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(40),
                      border: Border.all(color: Colors.red),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: Container(
                        height: 36,
                        width: 36,
                        decoration: BoxDecoration(
                          color: Color(0xffE2BB8D),
                          borderRadius: BorderRadius.circular(40),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: Color(0xff151867),
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            TextVidget(text: "Sizes", fontsize: 16),
            SizedBox(height: 8),
            Container(
              height: 80,
              width: double.infinity,
              color: Colors.white,
              child: Row(
                children: [
                  CustomContunair(
                    height: 40,
                    width: 40,
                    radius: BorderRadius.circular(10),
                    text: "XS",
                    textColor: Colors.black,
                    borderColor: Colors.grey,
                    borderWidth: 5,
                  ),
                  SizedBox(width: 16),
                  CustomContunair(
                    height: 40,
                    width: 40,
                    containerColor: Color(0xffDB3022),
                    radius: BorderRadius.circular(10),
                    text: "S",
                  ),
                  SizedBox(width: 16),
                  CustomContunair(
                    height: 40,
                    width: 40,
                    containerColor: Color(0xffDB3022),
                    radius: BorderRadius.circular(10),
                    text: "M",
                  ),
                  SizedBox(width: 16),
                  CustomContunair(
                    height: 40,
                    width: 40,
                    text: "L",
                    textColor: Colors.black,
                    radius: BorderRadius.circular(10),
                    borderColor: Colors.grey,
                  ),
                  SizedBox(width: 16),
                  CustomContunair(
                    height: 40,
                    width: 40,
                    radius: BorderRadius.circular(10),
                    borderColor: Colors.grey,
                    text: "XL",
                    textColor: Colors.black,
                  ),
                ],
              ),
            ),
            SizedBox(height: 10),
            TextVidget(text: "Category", fontsize: 16),
            Container(
              height: 140,
              width: double.infinity,
              color: Colors.white,
              child: Column(
                children: [
                  SizedBox(height: 20,),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomContunair(
                        height: 40,
                        width: 100,
                        containerColor: Color(0xffDB3022),
                        radius: BorderRadius.circular(10),
                        text: "All",
                      ),
                      CustomContunair(
                        height: 40,
                        width: 100,
                        radius: BorderRadius.circular(10),
                        borderColor: Colors.grey,
                        text: "Women",
                        textColor: Colors.black,
                      ),
                      CustomContunair(
                        height: 40,
                        width: 100,
                        radius: BorderRadius.circular(10),
                        borderColor: Colors.grey,
                        text: "Men",
                        textColor: Colors.black,
                      ),
                    ],
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      CustomContunair(
                        height: 40,
                        width: 100,
                        radius: BorderRadius.circular(10),
                        borderColor: Colors.grey,
                        text: "Boys",
                        textColor: Colors.black,
                      ),
                      SizedBox(width: 14),
                      CustomContunair(
                        height: 40,
                        width: 100,
                        radius: BorderRadius.circular(10),
                        borderColor: Colors.grey,
                        text: "Girls",
                        textColor: Colors.black,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 14),
            InkWell(
              onTap: (){
                Navigator.push(context,
                MaterialPageRoute(builder: (context)=>FiltersBrandScreen())
                );
              },
              child: SizedBox(
                height: 20,
                width: double.infinity,
                child: Row(
                  children: [
                    TextVidget(text: "Brand", fontsize: 16),
                    Spacer(),
                    IconWidget(icon: Icons.arrow_forward_ios,size: 20,),
                  ],
                ),
              ),
            ),
            TextVidget(
              text: "adidas Originals, Jack & Jones, s.Oliver",
              fontsize: 11,
              color: Colors.grey,
            ),
            Container(
              height: 70,
              width: double.infinity,
              color: Colors.white,
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomElevated(
                    text: "Discard",borderColor: Colors.black,
                    textColor: Colors.black,
                    height: 36,
                    width: 160,
                    onPressed: () {},
                    bgColor: Colors.white,
                  ),
                  CustomElevated(
                    text: "Apply",
                    height: 36,
                    width: 160,
                    onPressed: () {},
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
