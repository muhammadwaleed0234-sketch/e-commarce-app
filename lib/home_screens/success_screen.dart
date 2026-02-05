import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/widgets/custom_elevated.dart';
import 'package:man_app_projectd/widgets/custom_image.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';


class SuccessScreen extends StatefulWidget {
  const SuccessScreen({super.key});

  @override
  State<SuccessScreen> createState() => _SuccessScreenState();
}

class _SuccessScreenState extends State<SuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [
        SizedBox(height: 190.h,),
        Center(child: CustomImage(image: "assets/home_screen/rating_screen/photo11.png")),
        SizedBox(height: 50.h,),
        TextVidget(text: "Success!",fontsize: 34.sp,fontWeight: FontWeight.w700,),
        SizedBox(height: 10.h,),
        TextVidget(text: "Your order will be delivered soon.\nThank you for choosing our app!"),
        SizedBox(height: 140.h,),
        CustomElevated(text: "CONTINUE SHOPPING",onPressed: (){},),
      ],),
    );
  }
}
