import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/widgets/custom_image.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

import 'add_shapping_screen.dart';

class ShappingAddressScreen extends StatefulWidget {
  const ShappingAddressScreen({super.key});

  @override
  State<ShappingAddressScreen> createState() => _ShappingAddressScreenState();
}

class _ShappingAddressScreenState extends State<ShappingAddressScreen> {
  bool khan = false;
  bool jkhan = false;
  bool kkhan = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconWidget(icon: Icons.arrow_back_ios_new),
        title: TextVidget(text: "Shipping Addresses", fontsize: 18.sp),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 140.h,
              width: 343.w,
              color: Colors.white,
              child: Padding(
                padding:  EdgeInsets.only(left: 28.w, top: 18.h, right: 23.w),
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
                        TextVidget(text: "Edit", color: Colors.red),
                      ],
                    ),
                    SizedBox(height: 7.h),
                    TextVidget(
                      text:
                          "3 Newbridge Court\nChino Hills, CA 91709, United States",
                    ),
                    SizedBox(height: 2.h),
                    Row(
                      children: [
                        Checkbox(
                          value: khan,
                          onChanged: (bool? value) {
                            setState(() {
                              khan = value!;
                            });
                          },
                        ),
                        TextVidget(text: "Use as the shipping address"),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24.h),
            Container(
              height: 140.h,
              width: 343.w,
              color: Colors.white,
              child: Padding(
                padding: EdgeInsets.only(left: 28.w, top: 18.h, right: 23.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        TextVidget(text: "John Doe"),
                        Spacer(),
                        TextVidget(text: "Edit", color: Colors.red),
                      ],
                    ),
                    SizedBox(height: 3.h),
                    TextVidget(
                      text:
                          "3 Newbridge Court\nChino Hills, CA 91709, United States",
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: [
                        Checkbox(
                          value: jkhan,
                          onChanged: (bool? value) {
                            setState(() {
                              jkhan = value!;
                            });
                          },
                        ),
                        TextVidget(text: "Use as the shipping address"),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24.h),
            Container(
              height: 140.h,
              width: 343.w,
              color: Colors.white,
              child: Padding(
                padding:  EdgeInsets.only(left: 28.w, top: 18.h, right: 23.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        TextVidget(text: "John Doe"),
                        Spacer(),
                        TextVidget(text: "Edit", color: Colors.red),
                      ],
                    ),
                    SizedBox(height: 4.h),
                    TextVidget(
                      text:
                          "51 Riverside\nChino Hills, CA 91709, United States",
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        Checkbox(
                          value: kkhan,
                          onChanged: (bool? value) {
                            setState(() {
                              kkhan = value!;
                            });
                          },
                        ),
                        TextVidget(text: "Use as the shipping address"),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 40.h),
            Align(
              alignment: Alignment.centerRight,
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => AddShappingScreen(),
                    ),
                  );
                },
                child: CustomImage(
                  image: "assets/home_screen/rating_screen/photo10.png",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
