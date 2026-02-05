import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/widgets/custom_elevated.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_fild_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

class ForgotPassordScreen extends StatefulWidget {
  const ForgotPassordScreen({super.key});

  @override
  State<ForgotPassordScreen> createState() => _ForgotPassordScreenState();
}

class _ForgotPassordScreenState extends State<ForgotPassordScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
leading: InkWell(
  onTap: (){
    Navigator.pop(context);
  },
    child: IconWidget(icon: Icons.arrow_back_ios_new)),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextVidget(text: "Forgot password",fontWeight: FontWeight.w700,fontsize: 34.sp,),
            SizedBox(height: 87.h),
            TextVidget(text: "Please, enter your email address. You will receive a link to create a new password via email."),
            SizedBox(height: 16.h,),
            TextFildWidget(
              controller: TextEditingController(),
              labelText: "Email",
            ),
            SizedBox(height: 55.h,),
            CustomElevated(text: "SEND",fontSize: 11.sp,
              onPressed: (){},),
          ],
        ),
      ),
    );
  }
}
