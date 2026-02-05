import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/widgets/custom_elevated.dart';
import 'package:man_app_projectd/widgets/custom_image.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_fild_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

import 'checkout_screen.dart';

class MyBagScreen extends StatefulWidget {
  const MyBagScreen({super.key});

  @override
  State<MyBagScreen> createState() => _MyBagScreenState();
}

class _MyBagScreenState extends State<MyBagScreen> {
  List<Map<String, dynamic>> prodic = [
    {
      "image": "assets/bag_screens/photo1.png",
      "name": "Pullover",
      "color": "Black",
      "size": "L",
      "price": "51\$",
      "words": "2",
    },
    {
      "image": "assets/bag_screens/photo2.png",
      "name": "T-Shirt",
      "color": "Gray",
      "size": "R",
      "price": "30\$",
      "words": "2",
    },
    {
      "image": "assets/bag_screens/photo3.png",
      "name": "Sport Dresst",
      "color": "Gray",
      "size": "M",
      "price": "55\$",
      "words": "7",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 50.h),
            Align(
              alignment: Alignment.centerRight,
              child: IconWidget(icon: Icons.search),
            ),
            TextVidget(
              text: "My Bag",
              fontsize: 34.sp,
              fontWeight: FontWeight.w700,
            ),
            SizedBox(height: 24.h),
            SizedBox(
              height: 360,
              width: 343,
              child: ListView.builder(
                itemCount: prodic.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 18.h),
                    child: Container(
                      height: 115.h,
                      width: double.infinity,
                      color: Colors.white,
                      child: Row(
                        children: [
                          CustomImage(image: prodic[index]['image']),
                          Padding(
                            padding: EdgeInsets.only(top: 9.h, left: 12.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextVidget(
                                  text: prodic[index]['name'],
                                  fontsize: 16.sp,
                                ),
                                Row(
                                  children: [
                                    TextVidget(
                                      text: "Color:",
                                      fontsize: 11.sp,
                                      color: Colors.grey,
                                    ),
                                    SizedBox(width: 5.w),
                                    TextVidget(
                                      text: prodic[index]['color'],
                                      fontsize: 11.sp,
                                    ),
                                    SizedBox(width: 15.w),
                                    TextVidget(
                                      text: "Size",
                                      fontsize: 11.sp,
                                      color: Colors.grey,
                                    ),
                                    SizedBox(width: 5.w),
                                    TextVidget(text: prodic[index]['size']),
                                  ],
                                ),
                                Spacer(),
                                Row(
                                  children: [
                                    CustomImage(
                                      image:
                                          "assets/bag_screens/icon_screen/-.png",
                                    ),
                                    SizedBox(width: 10.w),
                                    TextVidget(text: prodic[index]['words']),
                                    SizedBox(width: 10.w),
                                    CustomImage(
                                      image:
                                          "assets/bag_screens/icon_screen/+.png",
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Spacer(),
                          Padding(
                            padding: EdgeInsets.only(
                              bottom: 15.h,
                              right: 12.w,
                              top: 5.h,
                            ),
                            child: Column(
                              children: [
                                IconWidget(
                                  icon: Icons.more_vert,
                                  color: Colors.grey,
                                ),
                                Spacer(),
                                TextVidget(
                                  text: prodic[index]['price'],
                                  fontWeight: FontWeight.w500,
                                ),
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
            SizedBox(height: 24.h),
            TextFildWidget(
              controller: TextEditingController(),
              labelText: "Enter your promo code",
              RIcon: InkWell(
                onTap: () {
                  showModalBottomSheet(
                    showDragHandle: true,
                    context: context,
                    builder: (context) {
                      return Padding(
                        padding:  EdgeInsets.symmetric(horizontal: 15.w),
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              TextFildWidget(
                                controller: TextEditingController(),
                                labelText: "Enter your promo code",
                                RIcon: Image.asset(
                                  "assets/bag_screens/icon_screen/arrow_icon.png",
                                ),
                              ),
                              SizedBox(height: 30.h),
                              SingleChildScrollView(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextVidget(
                                      text: "Your Promo Codes",
                                      fontsize: 18.sp,
                                    ),
                                    SizedBox(height: 14.h),
                                    Container(
                                      height: 80.h,
                                      width: double.infinity,
                                      color: Colors.white,
                                      child: Row(
                                        children: [
                                          Container(
                                            height: 80.h,
                                            width: 80.w,
                                            decoration: BoxDecoration(
                                              color: Colors.red,
                                              borderRadius: BorderRadius.horizontal(
                                                left: Radius.circular(14.r),
                                              ),
                                            ),
                                            child: Row(
                                              children: [
                                                SizedBox(width: 5.w),
                                                TextVidget(
                                                  text: "10",
                                                  fontsize: 36.sp,
                                                  fontWeight: FontWeight.w800,
                                                  color: Colors.white,
                                                ),
                                                Column(
                                                  children: [
                                                    SizedBox(height: 22.h),
                                                    TextVidget(
                                                      text: "%",
                                                      color: Colors.white,
                                                    ),
                                                    TextVidget(
                                                      text: "off",
                                                      color: Colors.white,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(
                                              left: 15.w,
                                              top: 22.h,
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                TextVidget(
                                                  text: "Personal offer",
                                                  fontWeight: FontWeight.w500,
                                                ),
                                                TextVidget(
                                                  text: "mypromocode2020",
                                                  fontsize: 11.sp,
                                                ),
                                              ],
                                            ),
                                          ),
                                          Spacer(),
                                          Padding(
                                            padding: EdgeInsets.only(
                                              top: 12.h,
                                              right: 15.w,
                                            ),
                                            child: Column(
                                              children: [
                                                TextVidget(
                                                  text: "6 days remaining",
                                                  fontsize: 11.sp,
                                                  color: Colors.grey,
                                                ),
                                                SizedBox(height: 5.h),
                                                CustomElevated(
                                                  text: "Apply",
                                                  height: 36.h,
                                                  width: 93.w,
                                                  onPressed: () {},
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 20.h),
                              Container(
                                height: 80.h,
                                width: double.infinity,
                                color: Colors.white,
                                child: Row(
                                  children: [
                                    Stack(
                                      children: [
                                        CustomImage(
                                          image:
                                              "assets/bag_screens/botom_sheet_picture.png",
                                        ),
                                        Positioned(
                                          top: 10.h,
                                          left: 5.w,
                                          child: TextVidget(
                                            text: "15",
                                            fontsize: 38.sp,
                                            fontWeight: FontWeight.w700,
                                            color: Colors.black,
                                          ),
                                        ),
                                        Positioned(
                                          left: 50.w,
                                          top: 20.h,
                                          child: TextVidget(
                                            text: "%",
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        Positioned(
                                          left: 50.w,
                                          top: 33.h,
                                          child: TextVidget(
                                            text: "off",
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        top: 20.h,
                                        left: 14.w,
                                      ),
                                      child: Column(
                                        children: [
                                          TextVidget(
                                            text: "Summer Sale",
                                            fontsize: 16.sp,
                                          ),
                                          TextVidget(
                                            text: "textsummer2020",
                                            fontsize: 11.sp,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Spacer(),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        right: 15.w,
                                        top: 11.h,
                                      ),
                                      child: Column(
                                        children: [
                                          TextVidget(
                                            text: "23 days remaining",
                                            fontsize: 11.sp,
                                            color: Colors.grey,
                                          ),
                                          SizedBox(height: 6.h),
                                          CustomElevated(
                                            text: "Apply",
                                            height: 36.h,
                                            width: 93.w,
                                            onPressed: () {},
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 14.h),
                              Container(
                                height: 80.h,
                                width: double.infinity,
                                color: Colors.white,
                                child: Row(
                                  children: [
                                    Container(
                                      height: 80.h,
                                      width: 80.w,
                                      decoration: BoxDecoration(
                                        color: Colors.black,
                                        borderRadius: BorderRadius.horizontal(
                                          left: Radius.circular(14.r),
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          SizedBox(width: 5.w),
                                          TextVidget(
                                            text: "10",
                                            fontsize: 36.sp,
                                            fontWeight: FontWeight.w800,
                                            color: Colors.white,
                                          ),
                                          Column(
                                            children: [
                                              SizedBox(height: 22.h),
                                              TextVidget(
                                                text: "%",
                                                color: Colors.white,
                                              ),
                                              TextVidget(
                                                text: "off",
                                                color: Colors.white,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.only(
                                        left: 15.w,
                                        top: 22.h,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          TextVidget(
                                            text: "Personal offer",
                                            fontWeight: FontWeight.w500,
                                          ),
                                          TextVidget(
                                            text: "mypromocode2020",
                                            fontsize: 11.sp,
                                          ),
                                        ],
                                      ),
                                    ),
                                    Spacer(),
                                    Padding(
                                      padding:  EdgeInsets.only(
                                        top: 12.h,
                                        right: 15.w,
                                      ),
                                      child: Column(
                                        children: [
                                          TextVidget(
                                            text: "6 days remaining",
                                            fontsize: 11.sp,
                                            color: Colors.grey,
                                          ),
                                          SizedBox(height: 5.h),
                                          CustomElevated(
                                            text: "Apply",
                                            height: 36.h,
                                            width: 93.w,
                                            onPressed: () {},
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
                child: Image.asset(
                  "assets/bag_screens/icon_screen/arrow_icon.png",
                ),
              ),
            ),
            SizedBox(height: 20.h),
            Row(
              children: [
                TextVidget(text: "Total amount:", color: Colors.grey),
                Spacer(),
                TextVidget(text: "124\$", fontsize: 18.sp),
              ],
            ),
            SizedBox(height: 10.h),
            CustomElevated(text: "CHECK OUT", onPressed: () {
              Navigator.push(context,
              MaterialPageRoute(builder: (context)=>CheckoutScreen()));
            }),
          ],
        ),
      ),
    );
  }
}
