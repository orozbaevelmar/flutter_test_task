import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test_task/core/theme/load_board_colors.dart';

class CustomAppBar extends StatefulWidget implements PreferredSizeWidget {
  final String titleText;
  final bool centerTitle;
  final List<Widget>? actions;

  const CustomAppBar({
    super.key,
    required this.titleText,
    this.centerTitle = false,
    this.actions,
  });

  @override
  State<CustomAppBar> createState() => _CustomAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _CustomAppBarState extends State<CustomAppBar> {
  @override
  Widget build(BuildContext context) {
    return AppBar(
      centerTitle: widget.centerTitle,
      titleSpacing: 0,
      backgroundColor: LoadBoardColors.neutral,
      actionsPadding: EdgeInsets.only(right: 16),
      leadingWidth: 10,

      //actionsPadding: EdgeInsets.only(right: 20),
      actions: widget.actions,
      iconTheme: const IconThemeData(color: LoadBoardColors.neutral),
      elevation: 0,
      title: Padding(
        padding: EdgeInsets.only(left: 16.w),
        child: Text(
          widget.titleText,
          style: TextStyle(
            color: LoadBoardColors.neutral,
            fontSize: 22.sp,
            fontFamily: 'Manrope',
            fontWeight: FontWeight.w500,
            height: 1.09.sp,
          ),
        ),
      ),
    );
  }
}
