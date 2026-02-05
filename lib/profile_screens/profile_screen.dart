import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/profile_screens/setting_screen.dart';
import 'package:man_app_projectd/widgets/custom_image.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

import 'my_oders_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding:  EdgeInsets.only(left: 14.w, right: 12.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 45.h),
              Align(
                alignment: Alignment.centerRight,
                child: IconWidget(icon: Icons.search),
              ),
              SizedBox(height: 30.h),
              TextVidget(
                text: "My profile",
                fontsize: 34.sp,
                fontWeight: FontWeight.w700,
              ),
              SizedBox(height: 24.h),
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(40),
                    child: CustomImage(
                      image: "assets/shop_screen,profile/waleed.png",
                      width: 64.w,
                      height: 64.h,
                    ),
                  ),
                  SizedBox(width: 18.w),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextVidget(text: "Muhammad waleed", fontsize: 18.sp),
                      TextVidget(
                        text: "muhammadwaleed1003@gmail.com",
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 30.h),
              InkWell(
                onTap: (){
                  Navigator.push(context,
                  MaterialPageRoute(builder: (context)=>MyOdersScreen())
                  );
                },
                child: SizedBox(
                  height: 72.h,
                  width: double.infinity,
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextVidget(text: "My orders", fontsize: 16.sp),
                          TextVidget(
                            text: "Already have 12 orders",
                            fontsize: 11.sp,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                      Spacer(),
                      Column(
                        children: [
                          SizedBox(height: 6.h),
                          IconWidget(
                            icon: Icons.arrow_forward_ios,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 72.h,
                width: double.infinity,
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextVidget(text: "Shipping addresses", fontsize: 16.sp),
                        TextVidget(
                          text: "3 ddresses",
                          fontsize: 11.sp,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                    Spacer(),
                    Column(
                      children: [
                        SizedBox(height: 5.h),
                        IconWidget(
                          icon: Icons.arrow_forward_ios,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 72.h,
                width: double.infinity,
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextVidget(text: "Payment methods", fontsize: 16.sp),
                        TextVidget(
                          text: "Visa  **34",
                          fontsize: 11.sp,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                    Spacer(),
                    Column(children: [SizedBox(height: 5.h,),
                      IconWidget(icon: Icons.arrow_forward_ios,color: Colors.grey,)],)
                  ],
                ),
              ),
              SizedBox(
                height: 72.h,
                width: double.infinity,
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextVidget(text: "Promocodes", fontsize: 16.sp),
                        TextVidget(
                          text: "You have special promocodes",
                          fontsize: 11.sp,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                    Spacer(),
                    Column(children: [SizedBox(height: 5.h,),
                      IconWidget(icon: Icons.arrow_forward_ios,color: Colors.grey,)],)
                  ],
                ),
              ),
              SizedBox(
                height: 72.h,
                width: double.infinity,
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextVidget(text: "My reviews", fontsize: 16.sp),
                        TextVidget(
                          text: "Reviews for 4 items",
                          fontsize: 11.sp,
                          color: Colors.grey,
                        ),
                      ],
                    ),
                    Spacer(),
                    Column(children: [SizedBox(height: 5.h,),
                      IconWidget(icon: Icons.arrow_forward_ios,color: Colors.grey,)],)
                  ],
                ),
              ),
              InkWell(
                onTap: (){
                  Navigator.push(context,
                      MaterialPageRoute(builder: (context)=>SettingScreen())
                  );
                },
                child: SizedBox(
                  height: 72.h,
                  width: double.infinity,
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextVidget(text: "Settings", fontsize: 16.sp),
                          TextVidget(
                            text: "Notifications, password",
                            fontsize: 11.sp,
                            color: Colors.grey,
                          ),
                        ],
                      ),
                      Spacer(),
                      Column(children: [SizedBox(height: 5.h,),
                        IconWidget(icon: Icons.arrow_forward_ios,color: Colors.grey,)],)
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
