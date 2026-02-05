import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/widgets/custom_elevated.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_fild_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool vvalue = false;
  bool vaalue = false;
  bool vallue = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 50.h),
              Row(
                children: [
                  IconWidget(icon: Icons.arrow_back_ios_new),
                  Spacer(),
                  IconWidget(icon: CupertinoIcons.search),
                ],
              ),
              SizedBox(height: 18.h),
              TextVidget(
                text: "Settings",
                fontWeight: FontWeight.w700,
                fontsize: 34.sp,
              ),
              SizedBox(height: 20.h),
              TextVidget(text: "Personal Information", fontsize: 16.sp),
              SizedBox(height: 20.h),
              TextFildWidget(
                controller: TextEditingController(),
                labelText: "Full name",
              ),
              SizedBox(height: 23.h),
              TextFildWidget(
                keyboardType: TextInputType.number,
                controller: TextEditingController(),
                labelText: "Date of Barth",
              ),
              SizedBox(height: 45.h),
              InkWell(
                onTap: () {
                  showModalBottomSheet(
                    showDragHandle: true,
                    context: context,
                    builder: (context) {
                      return ListView(
                        children: [
                          Column(
                            children: [
                              TextVidget(text: "Password Change", fontsize: 18.sp),
                              SizedBox(height: 10.h),
                              TextFildWidget(
                                controller: TextEditingController(),
                                labelText: "OLd Password",
                              ),
                              SizedBox(height: 10.h),
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextVidget(
                                  text: "Forgot Password?  ",
                                  color: Colors.grey,
                                ),
                              ),
                              SizedBox(height: 25.h,),
                              TextFildWidget(controller: TextEditingController(),
                              labelText: "New Password",),
                              SizedBox(height: 25.h,),
                              TextFildWidget(controller: TextEditingController(),
                              labelText: "Repeat New Password",),
                              SizedBox(height: 30.h,),
                              CustomElevated(text: "SAVE PASSWORD",onPressed: (){},)
                            ],
                          ),
                        ],
                      );
                    },
                  );
                },
                child: SizedBox(
                  height: 20.h,
                  width: double.infinity,
                  child: Row(
                    children: [
                      TextVidget(
                        text: "Password",
                        fontsize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                      Spacer(),
                      TextVidget(text: "Change", fontWeight: FontWeight.w300),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 17.h),
              TextFildWidget(
                obscureText: true,
                controller: TextEditingController(),
                labelText: "Password",
                fontSize: 11.sp,
                textColor: Colors.grey,
              ),
              SizedBox(height: 50.h),
              TextVidget(text: "Notifications", fontsize: 16.sp),
              SizedBox(height: 20.h),
              Row(
                children: [
                  TextVidget(text: "Sales"),
                  Spacer(),
                  Switch(
                    activeThumbColor: Colors.green,
                    inactiveThumbColor: Colors.white,
                    value: vvalue,
                    onChanged: (bool? value) {
                      setState(() {
                        vvalue = value!;
                      });
                    },
                  ),
                ],
              ),
              SizedBox(height: 15.h),
              Row(
                children: [
                  TextVidget(text: "New arrivals"),
                  Spacer(),
                  Switch(
                    inactiveThumbColor: Colors.white,
                    activeThumbColor: Colors.green,
                    value: vaalue,
                    onChanged: (bool? value) {
                      setState(() {
                        vaalue = value!;
                      });
                    },
                  ),
                ],
              ),
              SizedBox(height: 15.h),
              Row(
                children: [
                  TextVidget(text: "Delivery status changes"),
                  Spacer(),
                  Switch(
                    inactiveThumbColor: Colors.white,
                    activeThumbColor: Colors.green,
                    value: vallue,
                    onChanged: (bool? value) {
                      setState(() {
                        vallue = value!;
                      });
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
