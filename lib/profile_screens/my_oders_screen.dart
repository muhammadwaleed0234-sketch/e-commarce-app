import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/widgets/custom_contunair.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

import 'orders_detile_screen.dart';

class MyOdersScreen extends StatelessWidget {
  const MyOdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> prodic = [
      {
        "oder no": "Order №1947034",
        "date": "05-12-2019",
        "track no": "IW3475453455",
        "quantity": "   3",
        "amount": "   112\$",
        "man": "delivered",
      },
      {
        "oder no": "Order №o8388237",
        "date": "10-6-2025",
        "track no": "IW3475453455",
        "quantity": "   8",
        "amount": "   582\$",
        "man": "kohat",
      },
      {
        "oder no": "Order №o83888837",
        "date": "10-8-2025",
        "track no": "IW3438383838",
        "quantity": "   16",
        "amount": "   2000\$",
        "man": "billitang",
      },
      {
        "oder no": "Order №o83888837",
        "date": "19-1-2026",
        "track no": "IW3438383838",
        "quantity": "   16",
        "amount": "   2000\$",
        "man": "billitang",
      },
    ];

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 50.h),
            Row(
              children: [
                IconWidget(icon: Icons.arrow_back_ios),
                Spacer(),
                IconWidget(icon: Icons.search),
              ],
            ),
            SizedBox(height: 20.h),
            TextVidget(
              text: "My Orders",
              fontsize: 34.sp,
              fontWeight: FontWeight.w700,
            ),
            SizedBox(height: 15.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomContunair(
                  height: 30.h,
                  width: 100.w,
                  containerColor: Colors.black,
                  text: "Delivered",
                  textColor: Colors.white,
                  radius: BorderRadius.circular(39.r),
                ),
                CustomContunair(
                  height: 30.h,
                  width: 100.w,
                  text: "Processing",
                  textColor: Colors.black,
                ),
                CustomContunair(
                  height: 30.h,
                  width: 100.w,
                  text: "Cancelled",
                  textColor: Colors.black,
                ),
              ],
            ),
            SizedBox(
              height: 550.h,
              width: double.infinity,
              child: ListView.builder(
                itemCount: prodic.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 24.h),
                    child: Container(
                      height: 164.h,
                      width: double.infinity,
                      color: Colors.white,
                      child: Padding(
                        padding:  EdgeInsets.only(
                          left: 19.w,
                          top: 19.h,
                          bottom: 20.h,
                          right: 15.w,
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                TextVidget(
                                  text: prodic[index]['oder no'],
                                  fontsize: 16.sp,
                                ),
                                Spacer(),
                                TextVidget(
                                  text: prodic[index]['date'],
                                  color: Colors.grey,
                                ),
                              ],
                            ),
                            SizedBox(height: 5.h),
                            Row(
                              children: [
                                TextVidget(
                                  text: "Tracking number:",
                                  color: Colors.grey,
                                ),
                                TextVidget(text: prodic[index]['track no']),
                              ],
                            ),
                            SizedBox(height: 5.h),
                            Row(
                              children: [
                                TextVidget(
                                  text: "Quantity:",
                                  color: Colors.grey,
                                ),
                                TextVidget(text: prodic[index]['quantity']),
                                Spacer(),
                                TextVidget(
                                  text: "Total Amount:",
                                  color: Colors.grey,
                                ),
                                TextVidget(text: prodic[index]['amount']),
                              ],
                            ),
                            Spacer(),
                            Row(
                              children: [
                                InkWell(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            OrdersDetileScreen(),
                                      ),
                                    );
                                  },
                                  child: CustomContunair(
                                    height: 36.h,
                                    width: 98.w,
                                    borderColor: Colors.black,
                                    radius: BorderRadius.circular(40.r),
                                    text: "Details",
                                    textColor: Colors.black,
                                  ),
                                ),
                                Spacer(),
                                TextVidget(
                                  text: prodic[index]['man'],
                                  color: Color(0xff2AA952),
                                ),
                              ],
                            ),
                          ],
                        ),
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
