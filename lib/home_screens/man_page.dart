import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/home_screens/product_card_screen.dart';
import 'package:man_app_projectd/widgets/custom_contunair.dart';
import 'package:man_app_projectd/widgets/custom_image.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

import 'man_2_page.dart';

class ManPage extends StatefulWidget {
  const ManPage({super.key});

  @override
  State<ManPage> createState() => _ManPageState();
}

class _ManPageState extends State<ManPage> {
  List<Map<String, dynamic>> items = [
    {
      "image": "assets/home_screen/photo1.png",
      "name": "Dorothy",
      "thinks": "Evening Dress",
      "price1": "15\$",
      "price2": "10\$",
    },
    {
      "image": "assets/home_screen/photo2.png",
      "name": "Dorothy",
      "thinks": "Evening Dress",
      "price1": "15\$",
      "price2": "10\$",
    },
    {
      "image": "assets/home_screen/photo3.png",
      "name": "Dorothy",
      "thinks": "Evening Dress",
      "price1": "15\$",
      "price2": "10\$",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                CustomImage(
                  image: "assets/home_screen/man_image.png",
                  height: 536.h,
                  width: 376.w,
                ),
                Positioned(
                  top: 350.h,
                  child: Padding(
                    padding:  EdgeInsets.only(left: 15.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Fasshion\nSale",
                          style: TextStyle(
                            fontSize: 48.sp,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(right: 200.w),
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Man2Page(),
                                ),
                              );
                            },
                            child: Container(
                              height: 36.h,
                              width: 135.h,
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadiusGeometry.circular(30),
                              ),
                              child: Center(
                                child: Text(
                                  "Check",
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 33.h),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    TextVidget(
                      text: "New",
                      fontsize: 34.sp,
                      fontWeight: FontWeight.w700,
                    ),
                    Spacer(),
                    Align(
                      alignment: Alignment.bottomRight,
                      child: TextVidget(
                        text: "View all",
                        fontsize: 11.sp,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                  ],
                ),
                TextVidget(
                  text: "You’ve never seen it before!",
                  fontsize: 11.sp,
                  fontWeight: FontWeight.w300,
                  color: Colors.grey,
                ),
              ],
            ),
            SizedBox(height: 20.h),
            SizedBox(
              height: 300.h,
              width: double.infinity,
              child: ListView.builder(
                itemCount: items.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  return Padding(
                    padding:  EdgeInsets.only(left: 15.w),
                    child: SizedBox(
                      height: 270.h,
                      width: 150.w,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Stack(
                            children: [
                              InkWell(
                                onTap: (){
                                  Navigator.push(context, 
                                  MaterialPageRoute(builder: (context)=>ProductCardScreen())
                                  );
                                },
                                  child: CustomImage(image: items[index]['image'])),
                              Positioned(
                                top: 8.h,
                                left: 8.w,
                                child: CustomContunair(
                                  height: 24.h,
                                  width: 40.w,
                                  containerColor: Colors.black,radius: BorderRadius.circular(25),
                                  text: "NEW",fontSize: 11.sp,
                                ),
                              ),
                            ],
                          ),
                          Row(
                            children: [
                              IconWidget(
                                icon: Icons.star,
                                color: Color(0xffFFBA49),
                                size: 14.sp,
                              ),
                              IconWidget(
                                icon: Icons.star,
                                color: Color(0xffFFBA49),
                                size: 14.sp,
                              ),
                              IconWidget(
                                icon: Icons.star,
                                color: Color(0xffFFBA49),
                                size: 14.sp,
                              ),
                              IconWidget(
                                icon: Icons.star,
                                color: Color(0xffFFBA49),
                                size: 14.sp,
                              ),
                              IconWidget(
                                icon: Icons.star,
                                color: Color(0xffFFBA49),
                                size: 14.sp,
                              ),
                              TextVidget(text: "(10)", color: Colors.grey),
                            ],
                          ),
                          TextVidget(
                            text: items[index]['name'],
                            fontsize: 11.sp,
                            color: Colors.grey,
                          ),
                          TextVidget(
                            text: items[index]['thinks'],
                            fontsize: 16.sp,
                          ),
                          Row(
                            children: [
                              TextVidget(
                                text: items[index]['price1'],
                                color: Colors.grey,
                              ),
                              SizedBox(width: 5.w),
                              TextVidget(text: items[index]['price2']),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
