import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/widgets/custom_contunair.dart';
import 'package:man_app_projectd/widgets/custom_image.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

class Man2Page extends StatefulWidget {
  const Man2Page({super.key});

  @override
  State<Man2Page> createState() => _Man2PageState();
}

class _Man2PageState extends State<Man2Page> {
  List<Map<String, dynamic>> prodic = [
    {
      "image": "assets/home_screen/man_2/1photo.png",
      "name": "Dortothy Parkins",
      "thinks": "Evening Dress",
      "price1": "55\$",
      "price2": "30\$",
      "stack": "-10%"
    },
    {
      "image": "assets/home_screen/man_2/6photo.png",
      "name": "Dortothy Parkins",
      "thinks": "Evening Dress",
      "price1": "55\$",
      "price2": "30\$",
      "stack": "-15%"
    },
    {
      "image": "assets/home_screen/man_2/3photo.png",
      "name": "Dortothy Parkins",
      "thinks": "Evening Dress",
      "price1": "55\$",
      "price2": "30\$",
      "stack": "-20%",
    },
  ];
  List<Map<String , dynamic>> items = [
    {
      "images": "assets/home_screen/photo1.png",
      "names": "Sitlly",
      "think": "Sport Dress",
      "1price": "15\$",
      "2price": "12\$",
    },
    {
      "images": "assets/home_screen/man_2/photo4.png",
      "names": "Sitlly",
      "think": "Sport Dress",
      "1price": "15\$",
      "2price": "12\$",
    },
    {
      "images": "assets/home_screen/man_2/4photo.png",
      "names": "Sitlly",
      "think": "Sport Dress",
      "1price": "15\$",
      "2price": "12\$",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
           Stack(
             children: [
               CustomImage(
                 image: "assets/home_screen/man_2/man_waleed.png",
                 height: 196.h,
                 width: 376.w,
               ),Positioned(
                 top: 120,
                 left: 16,
                 child: TextVidget(
                   text: "Street clothes",
                   fontsize: 34.sp,
                   fontWeight: FontWeight.w900,
                   color: Colors.white,
                 ),
               ),
             ],
           ),
            SizedBox(height: 36.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      TextVidget(
                        text: "Sale",
                        fontsize: 34.sp,
                        fontWeight: FontWeight.w700,
                      ),
                      Spacer(),
                      TextVidget(
                        text: "View All",
                        fontsize: 11.sp,
                        color: Colors.grey,
                      ),
                    ],
                  ),
                  TextVidget(
                    text: "Super Summer Sale",
                    fontsize: 11.sp,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 20.h),
                  SizedBox(
                    height: 275.h,
                    width: double.infinity,
                    child: ListView.builder(
                      itemCount: prodic.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            Padding(
                              padding:EdgeInsets.only(left: 15.w),
                              child: SizedBox(
                                height: 270.h,
                                width: 150.w,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                   Stack(clipBehavior: Clip.none,
                                     children: [
                                       CustomImage(
                                         image: prodic[index]['image'],
                                         height: 184.h,
                                         width: 148.w,
                                       ),
                                       Positioned(
                                         top: 8.h,
                                           left: 8.w,
                                           child: CustomContunair(height: 24.h, width: 40.w,
                                             radius: BorderRadius.circular(25.r),
                                             containerColor: Colors.red,text: prodic[index]['stack'],
                                           ),
                                       ),
                                       Positioned(
                                         right: -5.w,
                                           bottom: -30.h,
                                           child: CustomImage(image: "assets/home_screen/man_2/7photo.png"))
                                     ],
                                   ),
                                    Row(
                                      children: [
                                        IconWidget(
                                          icon: Icons.star,
                                          color: Color(0xffFFBA49),
                                          size: 14.sp,
                                        ),
                                        IconWidget(icon: Icons.star, color: Color(0xffFFBA49), size: 14.sp,),
                                        IconWidget(icon: Icons.star, color: Color(0xffFFBA49), size: 14.sp,),
                                        IconWidget(icon: Icons.star, color: Color(0xffFFBA49), size: 14.sp,),
                                        IconWidget(icon: Icons.star, color: Color(0xffFFBA49), size: 14.sp,),
                                        TextVidget(text: "(10)", fontsize: 11.sp, color: Colors.grey,),],),
                                    TextVidget(
                                      text: prodic[index]['name'],
                                      fontsize: 11.sp,
                                      color: Colors.grey,
                                    ),
                                    TextVidget(
                                      text: prodic[index]['thinks'],
                                      fontsize: 16.sp,
                                    ),
                                    Row(
                                      children: [
                                        TextVidget(
                                          text: prodic[index]['price1'],
                                          color: Colors.grey,
                                        ),
                                        SizedBox(width: 20),
                                        TextVidget(
                                          text: prodic[index]['price2'],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 40),
                  Row(
                    children: [
                      TextVidget(
                        text: "New",
                        fontsize: 34.sp,
                        fontWeight: FontWeight.w700,
                      ),
                      Spacer(),
                      TextVidget(text: "View all", fontsize: 11),
                    ],
                  ),
                  TextVidget(
                    text: "You’ve never seen it before!",
                    fontsize: 11.sp,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    height: 260,
                    width: double.infinity,
                    child: ListView.builder(
                      itemCount: items.length,
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 15),
                              child: SizedBox(
                                height: 270.h,
                                width: 150.w,
                                child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                   Stack(
                                     children: [
                                       CustomImage(
                                         image: items[index]['images'],
                                         height: 184.h,
                                         width: 148.w,
                                       ),
                                       Positioned(
                                           top: 8.h,
                                           left: 8.w,
                                           child: CustomContunair(height: 24.h, width: 40.w,
                                         radius: BorderRadius.circular(25),
                                         containerColor: Colors.black,text: "New",fontSize: 11.sp,))
                                     ],
                                   ),
                                    Row(children: [
                                      IconWidget(icon: Icons.star_rate,color: Color(0xffFFBA49),size: 14.sp,),
                                      IconWidget(icon: Icons.star_rate,color: Color(0xffFFBA49),size: 14.sp,),
                                      IconWidget(icon: Icons.star_rate,color: Color(0xffFFBA49),size: 14.sp,),
                                      IconWidget(icon: Icons.star_rate,color: Color(0xffFFBA49),size: 14.sp,),
                                      IconWidget(icon: Icons.star_rate,color: Color(0xffFFBA49),size: 14.sp,),
                                      TextVidget(text: "(10)",fontsize: 11.sp,color: Colors.grey,)
                                    ],
                                    ),
                                    TextVidget(text: items[index]['names'],fontsize: 11.sp,color: Colors.grey,),
                                    TextVidget(text: items[index]['think'],fontsize: 16.sp,),
                                    Row(
                                      children: [
                                        TextVidget(text: items[index]['1price'],color: Colors.grey,),
                                        SizedBox(width: 10.w,),
                                        TextVidget(text: items[index]['2price'])
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
