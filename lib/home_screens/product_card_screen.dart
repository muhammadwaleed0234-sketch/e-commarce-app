import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/home_screens/rating_and_reviwe_screen.dart';
import 'package:man_app_projectd/home_screens/shapping_address_screen.dart';
import 'package:man_app_projectd/widgets/custom_contunair.dart';
import 'package:man_app_projectd/widgets/custom_elevated.dart';
import 'package:man_app_projectd/widgets/custom_image.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

class ProductCardScreen extends StatefulWidget {
  const ProductCardScreen({super.key});

  @override
  State<ProductCardScreen> createState() => _ProductCardScreenState();
}

class _ProductCardScreenState extends State<ProductCardScreen> {
  List<Map<String, dynamic>> prodic = [
    {"image1": "assets/home_screen/man_2/8photo.png"},
    {"image1": "assets/home_screen/man_2/9photo.png"},
    {"image1": "assets/home_screen/man_2/12photo.png"},
    {"image1": "assets/home_screen/man_2/11photo.png"},
  ];
  List<Map<String, dynamic>> items = [
    {
      "image": "assets/home_screen/man_2/13photo.png",
      "name": "Dorothy Parkins",
      "think": "Evening Dress",
      "price1": "15\$",
      "price2": "12\$",
      "text": "-20%",
    },
    {
      "image": "assets/home_screen/man_2/14photo.png",
      "name": "Dorothy Parkins",
      "think": "Towar Dress",
      "price1": "76\$",
      "price2": "45\$",
      "text": "NEW",
    },
    {
      "image": "assets/home_screen/man_2/15photo.png",
      "name": "Dorothy Parkins",
      "think": "evening Dress",
      "price1": "25\$",
      "price2": "14\$",
      "text": "NEW",
    },
  ];
  int salectindex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconWidget(icon: Icons.arrow_back_ios_new),
        title: Center(
          child: TextVidget(text: "Short dress", fontsize: 18.sp),
        ),
        actions: [IconWidget(icon: Icons.share)],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 415.h,
                width: double.infinity.w,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: prodic.length,
                  itemBuilder: (context, index) {
                    return SizedBox(
                      width: 280.w,
                      child: CustomImage(image: prodic[index]['image1'],height: 384,width: 275,),
                    );
                  },
                ),
              ),
              SizedBox(height: 10.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        showDragHandle: true,
                        builder: (context) {
                          return ListView(
                            children: [
                              Padding(
                                padding:  EdgeInsets.symmetric(horizontal: 16.w),
                                child: Column(
                                  children: [
                                    ListTile(
                                      title: Center(
                                        child: TextVidget(
                                          text: "Select size",
                                          fontsize: 18.sp,
                                        ),
                                      ),
                                    ),

                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        CustomContunair(
                                          height: 40.h,
                                          width: 100.w,
                                          radius: BorderRadius.circular(10.r),
                                          containerColor: Colors.white,
                                          border: Border.all(),
                                          text: "XS",
                                          textColor: Colors.black,
                                        ),
                                        CustomContunair(
                                          height: 40.h,
                                          width: 100.w,
                                          containerColor: Colors.white,
                                          radius: BorderRadius.circular(10.r),
                                          text: "S",
                                          textColor: Colors.black,
                                        ),
                                        CustomContunair(
                                          height: 40.h,
                                          width: 100.w,
                                          containerColor: Colors.white,
                                          radius: BorderRadius.circular(10.r),
                                          text: "M",
                                          textColor: Colors.black,
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 16.h,),
                                    Row(
                                      children: [
                                        CustomContunair(height: 40.h, width: 100.w,containerColor: Colors.white,
                                        radius: BorderRadius.circular(10.r),
                                          text: "L",textColor: Colors.black,
                                        ),
                                        SizedBox(width: 14.w,),
                                        CustomContunair(height: 40.h, width: 100.w,containerColor: Colors.white,
                                        radius: BorderRadius.circular(10.r),
                                          text: "XL",textColor: Colors.black,
                                        ),
                                      ],
                                    ),
                                    SizedBox(height: 24.h),
                                    Divider(),
                                    SizedBox(height: 15.h,),
                                    Row(
                                      children: [
                                        TextVidget(text: "Size info"),
                                        Spacer(),
                                        IconWidget(icon: Icons.arrow_forward_ios_rounded,size: 17.sp,),
                                      ],
                                    ),
                                    SizedBox(height: 15.h,),
                                    Divider(),
                                    SizedBox(height: 30.h,),
                                    CustomElevated(text: "ADD TO CART",onPressed: (){
                                      Navigator.push(context,
                                      MaterialPageRoute(builder: (context)=>RatingAndReviweScreen())
                                      );
                                    },)
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                    child: Container(
                      height: 40.h,
                      width: 138.w,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10.r),
                        border: Border.all(color: Colors.red),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10.w),
                        child: Row(
                          children: [
                            TextVidget(text: "Size"),
                            Spacer(),
                            IconWidget(icon: Icons.keyboard_arrow_down_rounded),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    height: 40.h,
                    width: 138.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.r),
                      border: Border.all(color: Colors.black),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Row(
                        children: [
                          TextVidget(text: "Black"),
                          Spacer(),
                          IconWidget(icon: Icons.keyboard_arrow_down_outlined),
                        ],
                      ),
                    ),
                  ),
                  CustomImage(image: "assets/home_screen/man_2/7photo.png"),
                ],
              ),
              SizedBox(height: 22.h),
              Row(
                children: [
                  TextVidget(text: "H&M", fontsize: 24.sp),
                  Spacer(),
                  TextVidget(text: "\$19.99", fontsize: 24.sp),
                ],
              ),
              TextVidget(
                text: "Short black dress",
                fontsize: 11.sp,
                color: Colors.grey,
              ),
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
                    icon: Icons.star_rate,
                    color: Color(0xffFFBA49),
                    size: 14.sp,
                  ),
                  TextVidget(text: "(10)", fontsize: 11, color: Colors.grey),
                ],
              ),
              SizedBox(height: 15.h),
              TextVidget(
                text:
                    "Short dress in soft cotton jersey with decorative buttons down the front and a wide, frill-trimmed square neckline with concealed elastication. Elasticated seam under the bust and short puff sleeves with a small frill trim.",
              ),
              SizedBox(height: 15.h),
              Divider(),
              SizedBox(height: 15.h),
              Row(
                children: [
                  TextVidget(text: "Shipping info", fontsize: 16.sp),
                  Spacer(),
                 InkWell(
                   onTap: (){
                     Navigator.push(context,
                     MaterialPageRoute(builder: (context)=>ShappingAddressScreen())
                     );
                   },
                   child: SizedBox(height: 30.h,width: 200.w,child:  Align(alignment: Alignment.topRight,
                       child: IconWidget(icon: Icons.arrow_forward_ios_rounded,size: 17.sp,)),),
                 )
                ],
              ),
              SizedBox(height: 15.h),
              Divider(),
              SizedBox(height: 15.h),
              Row(
                children: [
                  TextVidget(text: "Support", fontsize: 16.sp),
                  Spacer(),
                  IconWidget(icon: Icons.arrow_forward_ios_rounded,size: 17.sp,),
                ],
              ),
              SizedBox(height: 15.h),
              Divider(),
              SizedBox(height: 15.h),
              Row(
                children: [
                  TextVidget(text: "You can also like this", fontsize: 18.sp),
                  Spacer(),
                  TextVidget(
                    text: "12 items",
                    fontsize: 11,
                    color: Colors.grey,
                  ),
                ],
              ),
              SizedBox(height: 10.h),
              SizedBox(
                width: double.infinity.w,
                height: 300.h,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: items.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(right: 11),
                      child: SizedBox(
                        width: 150.w,
                        height: 280.h,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              clipBehavior: Clip.none,
                              children: [
                                CustomImage(
                                  image: items[index]['image'],
                                  height: 184.h,
                                  width: 148.w,
                                ),
                                Positioned(
                                  top: 8.h,
                                  left: 8.w,
                                  child: CustomContunair(
                                    height: 24,
                                    width: 40,
                                    radius: BorderRadius.circular(25),
                                    containerColor: Colors.black,
                                    text: items[index]['text'],
                                    textColor: Colors.white,
                                  ),
                                ),
                                Positioned(
                                  bottom: -27.h,
                                  right: -5.w,
                                  child: CustomImage(
                                    image:
                                        "assets/home_screen/man_2/7photo.png",
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                IconWidget(
                                  icon: Icons.star_rate,
                                  size: 14.sp,
                                  color: Color(0xffFFBA49),
                                ),
                                IconWidget(
                                  icon: Icons.star_rate,
                                  size: 14.sp,
                                  color: Color(0xffFFBA49),
                                ),
                                IconWidget(
                                  icon: Icons.star_rate,
                                  size: 14.sp,
                                  color: Color(0xffFFBA49),
                                ),
                                IconWidget(
                                  icon: Icons.star_rate,
                                  size: 14.sp,
                                  color: Color(0xffFFBA49),
                                ),
                                IconWidget(
                                  icon: Icons.star_rate,
                                  size: 14.sp,
                                  color: Color(0xffFFBA49),
                                ),
                                TextVidget(
                                  text: "(10)",
                                  fontsize: 11.sp,
                                  color: Colors.grey,
                                ),
                              ],
                            ),
                            TextVidget(
                              text: items[index]['name'],
                              fontsize: 11.sp,
                              color: Colors.grey,
                            ),
                            TextVidget(
                              text: items[index]['think'],
                              fontsize: 16.sp,
                            ),
                            Row(
                              children: [
                                TextVidget(
                                  text: items[index]['price1'],
                                  color: Colors.grey,
                                ),
                                SizedBox(width: 15.w),
                                TextVidget(
                                  text: items[index]['price2'],
                                  color: Colors.red,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsetsGeometry.all(10.r),
        child: CustomElevated(text: "ADD TO CARD", onPressed: () {}),
      ),
    );
  }
}
