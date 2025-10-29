import 'package:first_flutter_app/core/app_colors.dart';
import 'package:flutter/material.dart';

class ImcResult extends StatelessWidget {
  final double height;
  final int weight;
  final int age;
  const ImcResult({
    super.key,
    required this.height,
    required this.weight,
    required this.age,
  });

  @override
  Widget build(BuildContext context) {
    final double imc;
    imc = weight / ((height / 100 * height / 100));
    return Scaffold(
      appBar: AppBar(
        title: const Text("IMC Result"),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.foreground,
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 15),
            child: Text(
              "Your IMC result:",
              style: TextStyle(
                fontSize: 38,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 100),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.backgroundComponent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(
                      getImcCategory(imc),
                      style:  TextStyle(fontSize: 30, color: getColorByImc(imc),fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      imc.toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 76,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height:12),
                    Padding(
                      padding: const EdgeInsets.only(left:13.0),
                      child: Text(getDescription(imc),style: const TextStyle(fontSize: 26, color: Colors.white,fontWeight: FontWeight.w500)),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context); 
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  "Go Back",
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),

      backgroundColor: AppColors.background,
    );
  }
  
  Color getColorByImc(double imc) {
    if (imc < 18.5) {
      return Colors.yellow;
    } else if (imc >= 18.5 && imc < 24.9) {
      return Colors.green;
    } else if (imc >= 25 && imc < 29.9) {
      return Colors.orange;
    } else {
      return Colors.red;
    }

  }
  
  String getImcCategory(double imc) {
    if (imc < 18.5) {
      return "Underweight";
    } else if (imc >= 18.5 && imc < 24.9) {
      return "Normal weight";
    } else if (imc >= 25 && imc < 29.9) {
      return "Overweight";
    } else {
      return "Obesity";
    }
  }
  
String getDescription(double imc) {
  if (imc < 18.5) {
    return "Your weight is below the healthy range. You may need to gain some weight.";
  } else if (imc >= 18.5 && imc < 24.9) {
    return "You have a healthy weight. Keep up your good habits!";
  } else if (imc >= 25 && imc < 29.9) {
    return "You are slightly above the healthy weight. Consider lifestyle changes.";
  } else {
    return "You are in the obesity range. It's important to seek guidance for a healthier weight.";
  }
}
}