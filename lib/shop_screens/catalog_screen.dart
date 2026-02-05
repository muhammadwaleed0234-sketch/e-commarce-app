import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/widgets/custom_contunair.dart';
import 'package:man_app_projectd/widgets/custom_image.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

import 'filters_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({super.key});

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  List<Map<String, dynamic>> items = [
    {
      "image": "assets/shop_screens/Photo7.png",
      "name": "Pullover",
      "prout": "Mango",
      "price": "15\$",
    },
    {
      "image": "assets/shop_screens/Photo7.png",
      "name": "Blouse",
      "prout": "Dorothy Perkins",
      "price": "34\$",
    },
    {
      "image": "assets/shop_screens/Photo7.png",
      "name": "T-shirt",
      "prout": "LOST Ink",
      "price": "13\$",
    },
    {
      "image": "assets/shop_screens/Photo7.png",
      "name": "Shirtt",
      "prout": "Topshop",
      "price": "52\$",
      "price": "52\$",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconWidget(icon: Icons.arrow_back_ios_new),
        actions: [IconWidget(icon: Icons.search)],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            SizedBox(height: 18.h),
            TextVidget(
              text: "Women’s tops",
              fontsize: 34.sp,
              fontWeight: FontWeight.w700,
            ),
            SizedBox(
              height: 35.h,
              width: double.infinity.w,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  Row(
                    children: [
                      CustomContunair(
                        height: 30.h,
                        width: 100.w,
                        containerColor: Colors.black,
                        radius: BorderRadius.circular(20),
                        text: "T-shirts",
                      ),
                      SizedBox(width: 10.w),
                      CustomContunair(
                        height: 30.h,
                        width: 100.w,
                        containerColor: Colors.black,
                        radius: BorderRadius.circular(20),
                        text: "Crop tops",
                      ),
                      SizedBox(width: 10.w),
                      CustomContunair(
                        height: 30.h,
                        width: 100.w,
                        containerColor: Colors.black,
                        radius: BorderRadius.circular(20),
                        text: "Sleeveless",
                      ),
                      SizedBox(width: 10.w),
                      CustomContunair(
                        height: 30.h,
                        width: 100.w,
                        containerColor: Colors.black,
                        radius: BorderRadius.circular(20),
                        text: "Shirts",
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 19.h),
            SizedBox(
              height: 24.h,
              width: 343.w,
              child: Row(
                children: [
                  InkWell(
                    onTap: (){
                      Navigator.push(context,
                      MaterialPageRoute(builder: (context)=>FiltersScreen())
                      );
                    },
                    child: Row(
                    children: [
                      IconWidget(icon: Icons.filter_list_sharp),
                      TextVidget(text: "Filters", fontsize: 11.sp),
                    ],
                                        ),
                  ),

                  SizedBox(width: 61.w),
                  IconWidget(
                    icon: CupertinoIcons.arrow_up_arrow_down,
                    size: 15.sp,
                  ),
                  SizedBox(width: 5.w),
                  TextVidget(text: "Price: lowest to high", fontsize: 11.sp),
                  SizedBox(width: 60.w),
                  InkWell(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        showDragHandle: true,
                        builder: (context) {
                          return ListView(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Center(
                                    child: TextVidget(
                                      text: "Sort by",
                                      fontsize: 18,
                                    ),
                                  ),
                                ],
                              ),

                              Padding(
                                padding: const EdgeInsets.only(left: 16,top: 30),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextVidget(text: "Popular", fontsize: 16),
                                    SizedBox(height: 25),
                                    TextVidget(text: "Newest", fontsize: 16),
                                    SizedBox(height: 25),
                                    TextVidget(
                                      text: "Customer review",
                                      fontsize: 16,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 20),
                              Container(
                                height: 48,
                                width: 375,
                                color: Colors.red,
                                child: Row(
                                  children: [
                                    SizedBox(width: 16,),
                                    TextVidget(
                                      text: "Price: lowest to high",
                                      color: Colors.white,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 25,),
                              Padding(
                                padding: const EdgeInsets.only(left: 16),
                                child: TextVidget(text: "Price: highest to low",fontsize: 16,),
                              )
                            ],
                          );
                        },
                      );
                    },
                    child: IconWidget(
                      icon: Icons.storage_outlined,
                      size: 17.sp,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),
            SizedBox(
              height: 480.h,
              width: double.infinity.w,
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 26.h),
                    child: Container(
                      height: 104.h,
                      width: 343.w,
                      color: Colors.white,
                      child: Row(
                        children: [
                          CustomImage(
                            image: items[index]['image'],
                            height: 104.h,
                            width: 108.w,
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 12.w, bottom: 20.h),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextVidget(
                                  text: items[index]['name'],
                                  fontsize: 16.sp,
                                ),
                                TextVidget(
                                  text: items[index]['prout'],
                                  fontsize: 11.sp,
                                  color: Colors.grey,
                                ),
                                SizedBox(height: 5.h),
                                Row(
                                  children: [
                                    IconWidget(
                                      icon: Icons.star,
                                      size: 13.sp,
                                      color: Color(0xffFFBA49),
                                    ),
                                    IconWidget(
                                      icon: Icons.star,
                                      size: 13.sp,
                                      color: Color(0xffFFBA49),
                                    ),
                                    IconWidget(
                                      icon: Icons.star,
                                      size: 13.sp,
                                      color: Color(0xffFFBA49),
                                    ),
                                    IconWidget(
                                      icon: Icons.star_border,
                                      size: 13.sp,
                                      color: Colors.grey,
                                    ),
                                    IconWidget(
                                      icon: Icons.star_border,
                                      size: 13.sp,
                                      color: Colors.grey,
                                    ),
                                    TextVidget(
                                      text: "(3)",
                                      fontsize: 8.sp,
                                      color: Colors.grey,
                                    ),
                                  ],
                                ),
                                TextVidget(text: items[index]['price']),
                              ],
                            ),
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
