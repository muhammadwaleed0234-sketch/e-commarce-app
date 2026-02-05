import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/widgets/custom_elevated.dart';
import 'package:man_app_projectd/widgets/custom_image.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

class OrdersDetileScreen extends StatelessWidget {
  const OrdersDetileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> items = [
      {
        "image": "assets/shop_screen,profile/photo2.png",
        "name": "Pullover",
        "prot": "Mango",
        "color": "Gray",
        "size": "L",
        "units": "1",
        "price": "51\$",
      },
      {
        "image": "assets/shop_screen,profile/photo3.png",
        "name": "Pullover",
        "prot": "Mango",
        "color": "Gray",
        "size": "L",
        "units": "1",
        "price": "51\$",
      },
      {
        "image": "assets/shop_screen,profile/photo4.png",
        "name": "Pullover",
        "prot": "Mango",
        "color": "Gray",
        "size": "L",
        "units": "1",
        "price": "51\$",
      },
      {
        "image": "assets/shop_screen,profile/photo1.png",
        "name": "Pullover",
        "prot": "Mango",
        "color": "Gray",
        "size": "L",
        "units": "1",
        "price": "51\$",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconWidget(icon: Icons.arrow_back_ios),
        title: Center(child: TextVidget(text: "Order Details", fontsize: 18.sp)),
        actions: [IconWidget(icon: Icons.search)],
      ),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 15.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10.h),
              Row(
                children: [
                  TextVidget(text: "Order №1947034", fontsize: 16.sp),
                  Spacer(),
                  TextVidget(text: "05-12-2019", color: Colors.grey),
                ],
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  TextVidget(text: "Order №1947034", color: Colors.grey),
                  TextVidget(text: " IW3475453455"),
                  Spacer(),
                  TextVidget(text: "Delivered", color: Color(0xff2AA952)),
                ],
              ),
              SizedBox(height: 15.h),
              TextVidget(text: "3 items"),
              SizedBox(height: 15.h),
              SizedBox(
                height: 360.h,
                width: double.infinity,
                child: ListView.builder(
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 24.h),
                      child: Container(
                        height: 105.h,
                        color: Colors.white,
                        child: Row(
                          children: [
                            CustomImage(
                              image: items[index]['image'],
                              height: 104.h,
                              width: 104.w,
                            ),
                            Expanded(
                              child: Padding(
                                padding:  EdgeInsets.only(
                                  left: 11.w,
                                  top: 10.h,
                                  right: 15.w,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    TextVidget(
                                      text: items[index]['name'],
                                      fontsize: 16.sp,
                                    ),
                                    TextVidget(
                                      text: items[index]['prot'],
                                      fontsize: 11.sp,
                                      color: Colors.grey,
                                    ),
                                    Row(
                                      children: [
                                        TextVidget(
                                          text: "Colors:",
                                          fontsize: 11.sp,
                                          color: Colors.grey,
                                        ),
                                        TextVidget(
                                          text: items[index]['color'],
                                          fontsize: 11.sp,
                                        ),
                                        SizedBox(width: 20.w),
                                        TextVidget(
                                          text: "Size:",
                                          fontsize: 11.sp,
                                          color: Colors.grey,
                                        ),
                                        TextVidget(
                                          text: items[index]['size'],
                                          fontsize: 11.sp,
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 10.h),
                                    Row(
                                      children: [
                                        TextVidget(
                                          text: "Units:",
                                          color: Colors.grey,
                                        ),
                                        TextVidget(text: items[index]['units']),
                                        Spacer(),
                                        TextVidget(text: items[index]['price']),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 30.h),
              TextVidget(
                text: "Order information",
                fontWeight: FontWeight.w500,
              ),
              SizedBox(height: 15.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextVidget(text: "Shipping Address:", color: Colors.grey),
                  Spacer(),
                  TextVidget(
                    text:
                        "3 Newbridge Court ,Chino Hills,\nCA 91709, United States",
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
              SizedBox(height: 25.h),
              Row(
                children: [
                  TextVidget(text: "Payment method:", color: Colors.grey),
                  SizedBox(width: 10.w),
                  CustomImage(image: "assets/shop_screen,profile/Card.png"),
                  SizedBox(width: 13.w),
                  TextVidget(
                    text: "**** **** **** 3947",
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
              SizedBox(height: 15.h),
              Row(
                children: [
                  TextVidget(text: "Discount:", color: Colors.grey),
                  SizedBox(width: 66.w),
                  TextVidget(
                    text: "10%, Personal promo code",
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
              SizedBox(height: 25),
              Row(
                children: [
                  TextVidget(text: "Total Amount:", color: Colors.grey),
                  SizedBox(width: 35.w),
                  TextVidget(text: "133\$", fontWeight: FontWeight.w500),
                ],
              ),
              SizedBox(height: 35.w),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomElevated(
                    text: "Reorder",
                    height: 37.h,
                    width: 150.w,
                    bgColor: Colors.white,
                    textColor: Colors.black,
                    borderColor: Colors.black,
                    fontWeight: FontWeight.w500,
                    onPressed: () {},
                  ),
                  CustomElevated(
                    text: "Leave feedback",
                    fontWeight: FontWeight.w500,
                    width: 150.w,
                    height: 37.h,
                    onPressed: (){},
                  ),
                ],
              ),
              SizedBox(height: 30.h,),
            ],
          ),
        ),
      ),
    );
  }
}
