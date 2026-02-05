import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/home_screens/success_screen.dart';
import 'package:man_app_projectd/widgets/custom_elevated.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

class AddShappingScreen extends StatefulWidget {
  const AddShappingScreen({super.key});

  @override
  State<AddShappingScreen> createState() => _AddShappingScreenState();
}

class _AddShappingScreenState extends State<AddShappingScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconWidget(icon: Icons.arrow_back_ios_new),
        title: TextVidget(text: "Adding Shipping Address", fontsize: 18.sp),
      ),
      body: Column(
        children: [
          Container(
            height: 64.h,
            width: 343.w,
            color: Colors.white,
            child: Row(
              children: [
                SizedBox(width: 20.w),
                TextVidget(text: "Full name", color: Colors.grey),
              ],
            ),
          ),
          SizedBox(height: 20.h),
          Container(
            height: 64.h,
            width: 343.w,
            color: Colors.white,
            child: Padding(
              padding:  EdgeInsets.only(left: 20.h, top: 15.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextVidget(text: "Address", fontsize: 11.sp, color: Colors.grey),
                  TextVidget(text: "3 Newbridge Court"),
                ],
              ),
            ),
          ),
          SizedBox(height: 20.h),
          Container(
            height: 64.h,
            width: 343.w,
            color: Colors.white,
            child: Padding(
              padding:  EdgeInsets.only(left: 20.w, top: 15.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextVidget(text: "City", fontsize: 11.sp, color: Colors.grey),
                  TextVidget(text: "Chino Hills"),
                ],
              ),
            ),
          ),
          SizedBox(height: 20.h),
          Container(
            height: 64.h,
            width: 343.w,
            color: Colors.white,
            child: Padding(
              padding:  EdgeInsets.only(left: 20.w, top: 15.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextVidget(
                    text: "State/Province/Region",
                    fontsize: 11.sp,
                    color: Colors.grey,
                  ),
                  TextVidget(text: "California"),
                ],
              ),
            ),
          ),
          SizedBox(height: 20.h),
          Container(
            height: 64.h,
            width: 343.w,
            color: Colors.white,
            child: Padding(
              padding:  EdgeInsets.only(left: 20.w, top: 15.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextVidget(
                    text: "Zip Code (Postal Code)",
                    fontsize: 11.sp,
                    color: Colors.grey,
                  ),
                  TextVidget(text: "91709"),
                ],
              ),
            ),
          ),
          SizedBox(height: 20.h),
          Container(
            height: 64.h,
            width: 343.w,
            color: Colors.white,
            child: Padding(
              padding:  EdgeInsets.only(left: 20.w, top: 15.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextVidget(text: "Country", fontsize: 11.sp, color: Colors.grey),
                  Row(mainAxisAlignment: MainAxisAlignment.end),
                  TextVidget(text: "United States"),
                ],
              ),
            ),
          ),
          SizedBox(height: 50.h),
          CustomElevated(text: "SAVE ADDRESS", onPressed: () {
            Navigator.push(context,
            MaterialPageRoute(builder: (context)=>SuccessScreen())
            );
          }),
        ],
      ),
    );
  }
}
