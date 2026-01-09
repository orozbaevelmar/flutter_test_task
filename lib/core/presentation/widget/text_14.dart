import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test_task/core/theme/load_board_colors.dart';

class Text_Def_16_w500_greyGray100 extends StatelessWidget {
  final String text;

  final double fontSizeSP;
  final Color color;
  final double? heightH;
  final int? maxLines;
  final FontWeight fontWeight;
  final double? letterSpacing;

  const Text_Def_16_w500_greyGray100(
    this.text, {
    super.key,

    this.fontSizeSP = 16,
    this.color = LoadBoardColors.success900,
    this.heightH,
    this.maxLines,
    this.fontWeight = FontWeight.w500,
    this.letterSpacing,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: maxLines,
      style: TextStyle(
        overflow: TextOverflow.ellipsis,
        color: color,
        fontFamily: 'Manrope',
        fontWeight: fontWeight,
        fontSize: fontSizeSP.sp,
        height: heightH?.h,
        letterSpacing: letterSpacing,
      ),
    );
  }
}
