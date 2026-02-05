import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/widgets/custom_elevated.dart';
import 'package:man_app_projectd/widgets/custom_image.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

class RatingAndReviweScreen extends StatefulWidget {
  const RatingAndReviweScreen({super.key});

  @override
  State<RatingAndReviweScreen> createState() => _RatingAndReviweScreenState();
}

class _RatingAndReviweScreenState extends State<RatingAndReviweScreen> {
  bool khan = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconWidget(icon: Icons.arrow_back_ios_new),
        title: TextVidget(text: "Navigation Bar/Headline", fontsize: 18.sp),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20.h),
              Row(
                children: [
                  TextVidget(text: "8 reviews", fontsize: 24.sp),
                  SizedBox(width: 100.w),
                  Checkbox(
                    value: khan,
                    onChanged: (bool? value) {
                      setState(() {
                        khan = value!;
                      });
                    },
                  ),
                  TextVidget(text: "With photo"),
                ],
              ),
              SizedBox(height: 28.h),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 357.h,
                    width: 311.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: 20.w,
                        top: 20.h,
                        right: 18.w,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextVidget(text: "Kim Shine"),
                          Row(
                            children: [
                              IconWidget(
                                icon: Icons.star_rate,
                                color: Color(0xffFFBA49),
                                size: 14.sp,
                              ),
                              IconWidget(
                                icon: Icons.star_rate,
                                color: Color(0xffFFBA49),
                                size: 14.sp,
                              ),
                              IconWidget(
                                icon: Icons.star_rate,
                                color: Color(0xffFFBA49),
                                size: 14.sp,
                              ),
                              IconWidget(
                                icon: Icons.star_rate,
                                color: Color(0xffFFBA49),
                                size: 14.sp,
                              ),
                              IconWidget(
                                icon: Icons.star_border_purple500_outlined,
                                size: 14.sp,
                                color: Colors.grey,
                              ),
                              Spacer(),
                              TextVidget(
                                text: "August 13, 2019",
                                fontsize: 11.sp,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                          SizedBox(height: 10.h),
                          TextVidget(
                            text:
                                "I loved this dress so much as soon as I tried it on I knew I had to buy it in another color. I am 5'3 about 155lbs and I carry all my weight in my upper body. When I put it on I felt like it thinned me put and I got so many compliments.",
                            color: Colors.grey,
                          ),
                          SizedBox(height: 15.h),
                          SizedBox(
                            height: 104.h,
                            width: double.infinity,
                            child: ListView(
                              scrollDirection: Axis.horizontal,
                              children: [
                                Row(
                                  children: [
                                    CustomImage(
                                      image:
                                          "assets/home_screen/rating_screen/photo1.png",
                                      height: 104.h,
                                      width: 104.w,
                                    ),
                                    SizedBox(width: 16.w),
                                    CustomImage(
                                      image:
                                          "assets/home_screen/rating_screen/photo2.png",
                                      height: 104.h,
                                      width: 104.w,
                                    ),
                                    SizedBox(width: 16.w),
                                    CustomImage(
                                      image:
                                          "assets/home_screen/rating_screen/photo3.png",
                                      height: 104.h,
                                      width: 104.w,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 22.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextVidget(
                                text: "Helpful",
                                fontsize: 11.sp,
                                color: Colors.grey,
                              ),
                              SizedBox(width: 7.w),
                              IconWidget(
                                icon: Icons.favorite,
                                color: Colors.grey,
                                size: 16.sp,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: -20.h,
                    left: -14.w,
                    child: CustomImage(
                      image: "assets/home_screen/rating_screen/stack.png",
                    ),
                  ),
                ],
              ),
              SizedBox(height: 30.h),
              Stack(
                children: [
                  Container(
                    height: 357.h,
                    width: 311.w,
                    color: Colors.white,
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: 22.w,
                        top: 22.h,
                        right: 18.w,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          TextVidget(text: "Matilda Brown"),
                          Row(
                            children: [
                              IconWidget(
                                icon: Icons.star,
                                color: Color(0xffFFBA49),
                                size: 14.sp,
                              ),
                              IconWidget(
                                icon: Icons.star,
                                color: Color(0xffFFBA49),
                                size: 14.sp,
                              ),
                              IconWidget(
                                icon: Icons.star,
                                color: Color(0xffFFBA49),
                                size: 14.sp,
                              ),
                              IconWidget(
                                icon: Icons.star_border_purple500_outlined,
                                color: Colors.grey,
                                size: 14.sp,
                              ),
                              IconWidget(
                                icon: Icons.star_border_purple500_outlined,
                                color: Colors.grey,
                                size: 14.sp,
                              ),
                              IconWidget(
                                icon: Icons.star_border_purple500_outlined,
                                color: Colors.grey,
                                size: 14.sp,
                              ),
                              Spacer(),
                              TextVidget(
                                text: "August 14, 2019",
                                fontsize: 11.sp,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                          SizedBox(height: 10.w),
                          TextVidget(
                            text:
                                "I loved this dress so much as soon as I tried it on I knew I had to buy it in another color. I am 5'3 about 155lbs and I carry all my weight in my upper body. When I put it on I felt like it thinned me put and I got so many compliments.",
                            color: Colors.grey,
                          ),
                          SizedBox(height: 20.h),
                          SizedBox(
                            height: 110.h,
                            width: double.infinity.w,
                            child: ListView(
                              scrollDirection: Axis.horizontal,
                              children: [
                                Row(
                                  children: [
                                    CustomImage(
                                      image:
                                          "assets/home_screen/rating_screen/photo4.png",
                                      height: 104.h,
                                      width: 104.w,
                                    ),
                                    SizedBox(width: 16.w),
                                    CustomImage(
                                      image:
                                          "assets/home_screen/rating_screen/photo6.png",
                                      height: 104.h,
                                      width: 104.w,
                                    ),
                                    SizedBox(width: 16.w),
                                    CustomImage(
                                      image:
                                          "assets/home_screen/rating_screen/photo5.png",
                                      height: 104.h,
                                      width: 104.w,
                                    ),
                                    SizedBox(width: 16.w),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 18.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextVidget(
                                text: "Helpful",
                                color: Colors.grey,
                                fontsize: 11.sp,
                              ),
                              SizedBox(width: 8.w),
                              IconWidget(
                                icon: Icons.favorite,
                                size: 15.sp,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomSheet: Padding(
        padding:  EdgeInsets.only(left: 200.w),
        child: CustomElevated(
          text: "Write a review",
          onPressed: () {
            showModalBottomSheet(
              context: context,
              showDragHandle: true,
              builder: (context) {
                return ListView(
                  children: [
                    Column(
                      children: [
                        ListTile(
                          title: Center(
                            child: TextVidget(
                              text: "What is you rate?",
                              fontsize: 18.sp,
                            ),
                          ),
                        ),
                        Padding(
                          padding:  EdgeInsets.symmetric(horizontal: 45.w),
                          child: Row(
                            children: [
                              IconWidget(
                                icon: Icons.star,
                                color: Color(0xffFFBA49),
                                size: 30.sp,
                              ),
                              SizedBox(width: 24.w),
                              IconWidget(
                                icon: Icons.star,
                                color: Color(0xffFFBA49),
                                size: 30.sp,
                              ),
                              SizedBox(width: 24.w),
                              IconWidget(
                                icon: Icons.star,
                                color: Color(0xffFFBA49),
                                size: 30.sp,
                              ),
                              SizedBox(width: 24.w),
                              IconWidget(
                                icon: Icons.star,
                                color: Color(0xffFFBA49),
                                size: 30,
                              ),
                              SizedBox(width: 24.h),
                              IconWidget(
                                icon: Icons.star_border,
                                color: Colors.grey,
                                size: 30.sp,
                              ),
                              SizedBox(width: 24.w),
                            ],
                          ),
                        ),
                        SizedBox(height: 30.h),
                        TextVidget(
                          text:
                              "Please share your opinion\n     about the product",
                          fontsize: 18.sp,
                        ),
                        SizedBox(height: 18.h),
                        Container(
                          height: 148.h,
                          width: 327.w,
                          color: Colors.white,
                          child: Padding(
                            padding:  EdgeInsets.symmetric(
                              horizontal: 14.w,
                              vertical: 11.h
                              ,
                            ),
                            child: TextVidget(
                              text:
                                  "I’m super happy with these! I’ve never bought jeans online before and I didn’t think they’d even fit, but it turns out they fit pretty perfectly. I got a size 28- I’m 5’6” and weigh about 127 lbs. They are tight but not suffocating ...",
                            ),
                          ),
                        ),
                        SizedBox(height: 45.h),
                        Padding(
                          padding:  EdgeInsets.symmetric(horizontal: 14.w),
                          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomImage(
                                image:
                                    "assets/home_screen/rating_screen/photo7.png",width: 104.w,height: 104.h,
                              ),
                              CustomImage(
                                image:
                                    "assets/home_screen/rating_screen/photo8.png",height: 104.h,width: 104.w,
                              ),
                              CustomImage(
                                image:
                                    "assets/home_screen/rating_screen/photo9.png",height: 104.h,width: 104.w,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 30.h,),
                        CustomElevated(text: "SENT REVIEW",onPressed: (){},),
                        SizedBox(height: 30.h,),
                      ],
                    ),
                  ],
                );
              },
            );
          },
          height: 36.h,
        ),
      ),
    );
  }
}
