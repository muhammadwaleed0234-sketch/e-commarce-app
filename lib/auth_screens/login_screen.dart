import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/widgets/custom_contunair.dart';
import 'package:man_app_projectd/widgets/custom_elevated.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

import '../botom_bar_screen.dart';
import '../widgets/text_fild_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: InkWell(
          onTap: (){
            Navigator.pop(context);
          },
            child: IconWidget(icon: Icons.arrow_back_ios_new))
      ),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 15.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextVidget(
              text: "Login",
              fontsize: 34.sp,
              fontWeight: FontWeight.w700,
            ),
            SizedBox(height: 70.h),
            TextFildWidget(controller: TextEditingController(),
              labelText: "Email",),
            SizedBox(height: 10.h),
            TextFildWidget(controller: TextEditingController(),
              labelText: "Password",),
            SizedBox(height: 16.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextVidget(text: "Forgot your password?"),
                IconWidget(icon: Icons.arrow_forward,color: Colors.red,)
              ],
            ),
            SizedBox(height: 32.h),
            CustomElevated(
              text: "LOGIN",
              onPressed: () {
                Navigator.push(context, 
                MaterialPageRoute(builder: (context)=>BotomBarScreen())
                );
              },
            ),
            SizedBox(height: 194.h),
            Align(
              alignment: Alignment.center,
              child: TextVidget(text: "Or login with social account"),
            ),
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CustomContunair(
                  height: 64.h,
                  width: 92.w,
                  containerColor: Colors.white,radius: BorderRadius.circular(15),
                  image: "assets/auth_screens/google.png",
                ),
                SizedBox(width: 16.w),
                CustomContunair(height: 64.h, width: 92.w,
                  containerColor: Colors.white,radius: BorderRadius.circular(15),
                image: "assets/auth_screens/ficbok.png",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
