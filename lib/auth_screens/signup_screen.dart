import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

import '../widgets/custom_contunair.dart';
import '../widgets/custom_elevated.dart';
import '../widgets/text_fild_widget.dart';
import 'forgot_passord_screen.dart';
import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController usernamecontroller = TextEditingController();
  final TextEditingController passwordcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconWidget(icon: Icons.arrow_back_ios_new)
      ),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10.h),
            TextVidget(
              text: "Sign up",
              fontsize: 34.sp,
              fontWeight: FontWeight.w800,
            ),
            SizedBox(height: 80.h),
            TextFildWidget(
              controller: TextEditingController(),
              labelText: 'username',
            ),
            SizedBox(height: 10.h),
            TextFildWidget(
              controller: TextEditingController(),
              labelText: 'Email',
            ),
            SizedBox(height: 10.h),
            TextFildWidget(obscureText: true,
              controller: TextEditingController(),
              labelText: 'password',RIcon: IconWidget(icon: CupertinoIcons.eye,size: 16,),
            ),
            SizedBox(height: 15.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                InkWell(
                  onTap: (){
                    Navigator.push(context, 
                    MaterialPageRoute(builder: (context)=>ForgotPassordScreen())
                    );
                  },
                    child: TextVidget(text: "Already have an account?")),
               IconWidget(icon: Icons.arrow_forward,color: Colors.red,)
              ],
            ),
            SizedBox(height: 50),
            CustomElevated(
              text: 'SIGN UP',
              onPressed: () {
                Navigator.push(context,
                MaterialPageRoute(builder: (context)=>LoginScreen())
                );
              },
            ),
            SizedBox(height: 100.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextVidget(
                    text: 'Or sign up with social account')],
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
                SizedBox(width: 20),
                CustomContunair(
                  height: 64.h,
                  width: 92.w,  containerColor: Colors.white,
                  radius: BorderRadius.circular(15),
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
