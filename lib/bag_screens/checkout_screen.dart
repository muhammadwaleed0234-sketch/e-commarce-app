import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/bag_screens/payment_card_screen.dart';
import 'package:man_app_projectd/widgets/custom_elevated.dart';
import 'package:man_app_projectd/widgets/custom_image.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 50.h),
              Row(
                children: [
                  IconWidget(icon: Icons.arrow_back_ios_new),
                  SizedBox(width: 113.w),
                  TextVidget(text: "Checkout", fontsize: 18.sp),
                ],
              ),
              SizedBox(height: 34.h),
              TextVidget(text: "Shipping address", fontsize: 16),
              SizedBox(height: 20.h),
              Container(
                height: 108.h,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.r),
                ),
                child: Padding(
                  padding: EdgeInsets.only(left: 28.w, top: 18.h, right: 23.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          TextVidget(
                            text: "Jane Doe",
                            fontWeight: FontWeight.w600,
                          ),
                          Spacer(),
                          TextVidget(text: "Change", color: Colors.red),
                        ],
                      ),
                      SizedBox(height: 10.h),
                      TextVidget(
                        text:
                            "3 Newbridge Court\nChino Hills, CA 91709, United States",
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 57.h),
              Row(
                children: [
                  TextVidget(text: "Payment", fontsize: 16.sp),
                  SizedBox(width: 198),
                  TextVidget(text: "Change", color: Colors.red),
                ],
              ),
              SizedBox(height: 17.h),
              Row(
                children: [
                  Image.asset("assets/bag_screens/icon_screen/card.png"),
                  SizedBox(width: 20.w),
                  TextVidget(text: "**** **** **** 3947"),
                ],
              ),
              SizedBox(height: 50),
              TextVidget(text: "Delivery method", fontsize: 16.sp),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 71,
                    width: 100,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 17.h),
                        CustomImage(
                          image: "assets/bag_screens/icon_screen/fedex.png",
                        ),
                        SizedBox(height: 10.h),
                        TextVidget(
                          text: " 2-3 days",
                          fontsize: 11.sp,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 71.h,
                    width: 100.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 17.h),
                        CustomImage(
                          image: "assets/bag_screens/icon_screen/usps.png",
                        ),
                        SizedBox(height: 10.h),
                        TextVidget(
                          text: " 2-3 days",
                          fontsize: 11.sp,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    height: 71.h,
                    width: 100.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 17.h),
                        CustomImage(
                          image: "assets/bag_screens/icon_screen/dhl.png",
                        ),
                        SizedBox(height: 10.h),
                        TextVidget(
                          text: " 2-3 days",
                          fontsize: 11.sp,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 50.h),
              Row(
                children: [
                  TextVidget(text: "Order:", color: Colors.grey),
                  Spacer(),
                  TextVidget(text: "112\$"),
                ],
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  TextVidget(text: "Delivery:", color: Colors.grey),
                  Spacer(),
                  TextVidget(text: "878\$"),
                ],
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  TextVidget(text: "Summary:", color: Colors.grey),
                  Spacer(),
                  TextVidget(text: "453\$"),
                ],
              ),
              SizedBox(height: 10.h),
              CustomElevated(
                text: "SUBMIT ORDER",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PaymentCardScreen(),
                    ),
                  );
                },
              ),
              SizedBox(height: 30.h),
            ],
          ),
        ),
      ),
    );
  }
}
