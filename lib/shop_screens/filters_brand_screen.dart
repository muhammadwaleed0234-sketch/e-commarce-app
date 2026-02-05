import 'package:flutter/material.dart';
import 'package:man_app_projectd/widgets/custom_elevated.dart';
import 'package:man_app_projectd/widgets/icon_widget.dart';
import 'package:man_app_projectd/widgets/text_fild_widget.dart';
import 'package:man_app_projectd/widgets/text_vidget.dart';

class FiltersBrandScreen extends StatefulWidget {
  const FiltersBrandScreen({super.key});

  @override
  State<FiltersBrandScreen> createState() => _FiltersBrandScreenState();
}

class _FiltersBrandScreenState extends State<FiltersBrandScreen> {

  bool khan = false;
  bool valuel = false;
  bool valuek = false;
  bool valuea = false;
  bool valueb = false;
  bool valuec = false;
  bool valued = false;
  bool evalue = false;
  bool fvalue = false;
  bool hvalue = false;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: IconWidget(icon: Icons.arrow_back_ios),
        title: Center(child: TextVidget(text: "Brand", fontsize: 18)),
      ),
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 2),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 20,),
              TextFildWidget(
                controller: TextEditingController(),
                lIcon: IconWidget(icon: Icons.search, color: Colors.grey),
                labelText: "Search",
                textColor: Colors.black,
                fillColor: Colors.white,
                borderColor: Colors.white,
                borderRadius: 50,
              ),
              SizedBox(height: 20,),
              CheckboxListTile(activeColor: Colors.red,
                  title: TextVidget(text: "adidas",fontsize: 16,),
                  value: khan, onChanged: (bool? value){
                setState(() {
                  khan = value!;
                });
              }),
              CheckboxListTile(activeColor: Colors.red,
                  title: TextVidget(text: "adidas Originals",fontsize: 16,color: Color(0xffDB3022),),
                  value: valuel, onChanged: (bool? value){
                setState(() {
                  valuel = value!;
                });
              }),
              CheckboxListTile(activeColor: Colors.red,
                 title: TextVidget(text: "Blend",fontsize: 16,),
                  value: valuek, onChanged: (bool? value){
                setState(() {
                  valuek = value!;
                });
              }),
          CheckboxListTile(activeColor: Colors.red,
                 title: TextVidget(text: "Boutique Moschino",fontsize: 16,),
                  value: valuea, onChanged: (bool? value){
                setState(() {
                  valuea = value!;
                });
              }),
          CheckboxListTile(activeColor: Colors.red,
                 title: TextVidget(text: "Champion",fontsize: 16,),
                  value: valueb, onChanged: (bool? value){
                setState(() {
                  valueb = value!;
                });
              }),
          CheckboxListTile(activeColor: Colors.red,
                 title: TextVidget(text: "Champion",fontsize: 16,),
                  value: valuec, onChanged: (bool? value){
                setState(() {
                  valuec = value!;
                });
              }),
          CheckboxListTile(activeColor: Colors.red,
                 title: TextVidget(text: "Jack & Jones",fontsize: 16,color: Colors.red,),
                  value: valued, onChanged: (bool? value){
                setState(() {
                  valued = value!;
                });
              }),
              CheckboxListTile(activeColor: Colors.red,
                  title: TextVidget(text: "Naf Naf",fontsize: 16,),
                  value: evalue, onChanged: (bool? value){
                setState(() {
                  evalue = value!;
                });
              }),
              CheckboxListTile(activeColor: Colors.red,
                title: TextVidget(text: "Red Valentino",fontsize: 16,),
                  value: fvalue, onChanged: (bool? value){
                setState(() {
                  fvalue = value!;
                });
              }),
              CheckboxListTile(activeColor: Colors.red,
                  title: TextVidget(
                    text: "s.Oliver",fontsize: 16,color: Colors.red,),
                  value: hvalue, onChanged: (bool? value){
                setState(() {
                  hvalue = value!;
                });
              }),SizedBox(height: 50,),
            ],
          ),
        ),
      ),
      bottomSheet: Padding(
        padding: const EdgeInsets.only(top: 15,left: 16,right: 16,bottom: 14),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomElevated(text: "Discard",textColor: Colors.black,width:  150,height:36,onPressed: (){},bgColor: Colors.white,
            borderColor: Colors.black,),
            CustomElevated(text: "Apply",width: 150,height: 36,onPressed: (){},)
          ],
        ),
      ),
    );
  }
}
