import 'package:first_flutter_app/core/app_colors.dart';
import 'package:first_flutter_app/core/text_style.dart';
import 'package:flutter/material.dart';

class HeightSelector extends StatefulWidget {
  final double  heightSelected;
  final  Function(double) onHeightChanged;
  const HeightSelector({super.key,required this.heightSelected, required this.onHeightChanged});

  @override
  State<HeightSelector> createState() => _HeightSelectorState();
}

class _HeightSelectorState extends State<HeightSelector> {
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left:16, right:16, bottom:16),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.backgroundComponent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Text("Altura", style: TextStyles.bodyText),
            Text(
              "${widget.heightSelected.toStringAsFixed(0)}  cm",
              style: TextStyle(
                fontSize: 38,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            Slider(
              value: widget.heightSelected,
              onChanged: (newHeight) {
                widget.onHeightChanged(newHeight);
              },
              min: 150,
              max: 220,
              divisions: 70,
              label: "${widget.heightSelected.toStringAsFixed(0)}  cm",
              activeColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}
