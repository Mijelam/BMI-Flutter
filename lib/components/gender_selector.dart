import 'package:first_flutter_app/core/app_colors.dart';
import 'package:first_flutter_app/core/text_style.dart';
import 'package:flutter/material.dart';

class GenderSelector extends StatefulWidget {
  const GenderSelector({super.key});

  @override
  State<GenderSelector> createState() => _GenderSelectorState();
}

class _GenderSelectorState extends State<GenderSelector> {
  String? genderSelector;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        //Man
        Expanded(
          child: GestureDetector(
            onTap:(){
              setState(() {
                genderSelector="Male";
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(top: 16 ,left: 16, bottom: 16, right: 8),
              child: Container(
                decoration: BoxDecoration(
                  color: genderSelector == "Male"
                      ? AppColors.backgroundComponentSelected
                      : AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(16),
                ),
              
                child: Column(
                  children: [
                    SizedBox(height:8),
                    Image.asset("assets/images/male.png", height: 100),
                    Text("Male", style: TextStyles.bodyText),
                  ],
                ),
              ),
            ),
          ),
        ),
        //Woman
        Expanded(
          child: GestureDetector(
            onTap:(){
              setState(() {
                genderSelector ="Female";
              });
            },
            child: Padding(
              padding: const EdgeInsets.only(top:16,right:16,bottom:16,left:8),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: genderSelector =="Female"
                      ? AppColors.backgroundComponentSelected
                      : AppColors.backgroundComponent,
                ),
                child: Column(
                  children: [
                    SizedBox(height:8),
                    Image.asset("assets/images/female.png", height: 100),
                    Text("Female", style: TextStyles.bodyText),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
