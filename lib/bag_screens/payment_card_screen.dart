import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:man_app_projectd/widgets/custom_image.dart';
import 'package:man_app_projectd/widgets/text_fild_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

class PaymentCardScreen extends StatefulWidget {
  const PaymentCardScreen({super.key});

  @override
  State<PaymentCardScreen> createState() => _PaymentCardScreenState();
}

class _PaymentCardScreenState extends State<PaymentCardScreen> {
  bool valuel = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: Icon(Icons.arrow_back_ios_new),
        title: Center(child: TextVidget(text: "Payment methods", fontsize: 18.sp)),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 20.h),
            TextVidget(text: "Your payment cards", fontsize: 16.sp),
            SizedBox(height: 30.h),
            CustomImage(image: "assets/bag_screens/icon_screen/Card (1).png"),
            Row(
              children: [
                Checkbox(
                  value: valuel,
                  onChanged: (bool? value) {
                    setState(() {
                      valuel = value!;
                    });
                  },
                ),
                TextVidget(text: "Use as default payment method"),
              ],
            ),
            CustomImage(image: "assets/bag_screens/icon_screen/Card 2.png"),
            Row(
              children: [
                Checkbox(
                  value: valuel,
                  onChanged: (bool? value) {
                    setState(() {
                      valuel = value!;
                    });
                  },
                ),
                TextVidget(text: "Use as default payment method"),
              ],
            ),
            Align(
              alignment: Alignment.centerRight,
              child: InkWell(
                onTap: () {
                  showModalBottomSheet(
                    context: context,
                    showDragHandle: true,
                    builder: (context) {
                      return ListView(
                        children: [
                          Center(child: TextVidget(text: "Add new card")),
                          SizedBox(height: 15.h),
                          Column(
                            children: [
                              TextFildWidget(
                                controller: TextEditingController(),
                                labelText: "Name on card",
                              ),
                              SizedBox(height: 15.h),
                              TextFildWidget(
                                controller: TextEditingController(),
                                labelText: "Card number",
                              ),
                              SizedBox(height: 15.h),
                              TextFildWidget(
                                controller: TextEditingController(),
                                labelText: "Expire Date",
                              ),
                              SizedBox(height: 15.h),
                              TextFildWidget(
                                controller: TextEditingController(),
                                labelText: "Cvv",
                                RIcon: Icon(Icons.opacity_rounded),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  );
                },
                child: CustomImage(
                  image: "assets/bag_screens/icon_screen/inactive.png",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
