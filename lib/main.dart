import 'package:first_flutter_app/core/app_colors.dart';
import 'package:first_flutter_app/views/imc_home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor:AppColors.primary,
          foregroundColor: AppColors.foreground,
          title:Text("IMC Calculator"),
        ),
        backgroundColor: AppColors.background,
        body: Home(),
        
      ),
    );
  }
}
