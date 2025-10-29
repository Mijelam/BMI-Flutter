import 'package:first_flutter_app/components/gender_selector.dart';
import 'package:first_flutter_app/components/heigh_selector.dart';
import 'package:first_flutter_app/components/number_selector.dart';
import 'package:first_flutter_app/core/app_colors.dart';
import 'package:first_flutter_app/core/text_style.dart';
import 'package:first_flutter_app/views/imc_result.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedWeight = 50;
  int selectedAge = 20;
  double selectedHeight = 150;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GenderSelector(),
        HeightSelector(heightSelected: selectedHeight,onHeightChanged: (newHeight){
          setState(() {
            selectedHeight=newHeight;
          });
        },),
        Row(children: [
          NumberSelector(title:"Weight",value:selectedWeight,onIncrement:() {
            setState(() {
              if(selectedWeight>=1){
                selectedWeight++;
              }
            }, );
          }, onDecrement: () { 
            setState(() {
              if(selectedWeight>1){
                selectedWeight--;
              }
              
            });
           },),
          NumberSelector(title:"Age",value: selectedAge,onIncrement:(){
            setState(() {
              if(selectedAge<120){
                selectedAge++;
              }
              
              },);
          }, onDecrement:(){
            setState(() {
              if(selectedAge>0){
                selectedAge--;
              }
              
            });
          },),
        ],),    Spacer(),
        Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            height: 60,
            width: double.infinity,
            child: ElevatedButton(onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context)=> ImcResult(height: selectedHeight,weight: selectedWeight,age: selectedAge,)));
            },style:ButtonStyle(
              shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ) ),
              backgroundColor: WidgetStateProperty.all(AppColors.primary)
            ), child:Text("Calcular IMC",style: TextStyles.bodyText,))),
        ),    
    ],);
  }
}