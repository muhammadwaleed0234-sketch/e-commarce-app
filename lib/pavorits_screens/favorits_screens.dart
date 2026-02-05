import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/widgets/custom_contunair.dart';
import 'package:man_app_projectd/widgets/custom_image.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

class FavoritsScreens extends StatefulWidget {
  const FavoritsScreens({super.key});

  @override
  State<FavoritsScreens> createState() => _FavoritsScreensState();
}

class _FavoritsScreensState extends State<FavoritsScreens> {

  List<Map<String , dynamic>> prodic = [
    {
    "image": "assets/bag_screens/photo.png",
    "like": "(10)",
    "think": "LIME",
    "name": "Shirt",
    "color": "Black",
    "size": "M",
    "price": "20\$",
    },
    {
    "image": "assets/bag_screens/1photo.png",
    "like": "(18)",
    "think": "&Berries",
    "name": "T-Shirt",
    "color": "Gray",
    "size": "L",
    "price": "54\$",
    },
    {
    "image": "assets/bag_screens/2photo.png",
    "like": "(92)",
    "think": "Mango",
    "name": "Longsleeve Violeta",
    "color": "Orange",
    "size": "H",
    "price": "43\$",
    },
    {
    "image": "assets/bag_screens/images (1).png",
    "like": "(32)",
    "think": "LIME",
    "name": "Shirt",
    "color": "Black",
    "size": "M",
    "price": "20\$",
    },
  ];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: TextVidget(text: "Favorites", fontsize: 18.sp),
        ),
        actions: [IconWidget(icon: Icons.search)],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 30.h,
            width: double.infinity.w,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                CustomContunair(
                  height: 30.h,
                  width: 100.w,
                  containerColor: Colors.black,
                  radius: BorderRadius.circular(40.r),
                  text: "Summer",
                ),
                SizedBox(width: 13.w),
                CustomContunair(
                  height: 30.h,
                  width: 100.w,
                  containerColor: Colors.black,
                  text: "T-Shirts",
                  radius: BorderRadius.circular(40.r),
                ),
                SizedBox(width: 13.w),
                CustomContunair(
                  height: 30.h,
                  width: 100.w,
                  containerColor: Colors.black,
                  text: "Shirts",
                  radius: BorderRadius.circular(40.r),
                ),
                SizedBox(width: 13.w),
                CustomContunair(
                  height: 30.h,
                  width: 100.w,
                  containerColor: Colors.black,
                  text: "Shirts",
                  radius: BorderRadius.circular(40.r),
                ),
              ],
            ),
          ),
          SizedBox(height: 15.h),
          Container(
            height: 24,
            width: 343,
            child: Row(
              children: [
                IconWidget(icon: Icons.filter_list_sharp),
                SizedBox(width: 5.w),
                TextVidget(text: "Filters", fontsize: 11.sp),
                SizedBox(width: 60.w),
                IconWidget(icon: CupertinoIcons.arrow_up_arrow_down, size: 15.sp),
                SizedBox(width: 5.w),
                TextVidget(text: "Price: lowest to high", fontsize: 11.sp),
                Spacer(),
                IconWidget(icon: Icons.view_module),
              ],
            ),
          ),
          SizedBox(
            height: 530,
            width: double.infinity,
            child: GridView.builder(
              itemCount: prodic.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                  childAspectRatio: 0.6,
                mainAxisSpacing: 10
              ),
              itemBuilder: (context, indes) {
                return SizedBox(
                  height: 340.h,
                  width: 165.w,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          CustomImage(image: prodic[indes]['image'],width: 162.w,height: 184.h,),
                        ],
                      ),
                      Positioned(

                          child: Image.asset("assets/bag_screens/inactive.png")),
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
                            icon: Icons.star,
                            color: Color(0xffFFBA49),
                            size: 14.sp,
                          ),
                          IconWidget(
                            icon: Icons.star,
                            color: Color(0xffFFBA49),
                            size: 14.sp,
                          ),
                          TextVidget(
                            text: prodic[indes]['like'],
                            color: Colors.grey,
                            fontsize: 11.sp,
                          ),
                        ],
                      ),
                      TextVidget(
                        text: prodic[indes]['think'],
                        fontsize: 11.sp,
                        color: Colors.grey,
                      ),
                      TextVidget(text: prodic[indes]['name'], fontsize: 16.sp),
                      Row(
                        children: [
                          TextVidget(
                            text: "Color:",
                            color: Colors.grey,
                            fontsize: 11.sp,
                          ),
                          SizedBox(width: 5.w),
                          TextVidget(text: prodic[indes]['color'], fontsize: 11.sp),
                          SizedBox(width: 26.w),
                          TextVidget(
                            text: "Size",
                            fontsize: 11.sp,
                            color: Colors.grey,
                          ),
                          SizedBox(width: 5.w),
                          TextVidget(text: prodic[indes]['size']),
                        ],
                      ),
                      TextVidget(text: prodic[indes]['price']),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
