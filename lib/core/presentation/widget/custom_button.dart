import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test_task/core/presentation/widget/text_14.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    this.onTap,
    required this.text,
    required this.colorText,
    this.colorButton,
  });

  final void Function()? onTap;
  final String text;
  final Color colorText;
  final Color? colorButton;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.all(8),
          decoration: ShapeDecoration(
            color: colorButton,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text_Def_16_w500_greyGray100(
            text,
            fontWeight: FontWeight.w400,
            color: colorText,
            heightH: 1.50,
          ),
        ),
      ),
    );
  }
}
