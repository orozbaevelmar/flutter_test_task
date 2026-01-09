import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test_task/core/theme/load_board_colors.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this.hintText,
    this.validator,
    this.controller,
    this.suffixIcon,
    this.prefixIcon,
    this.contentPadding,
    this.readOnly = false,
    this.onTap,
    this.heightH = 44,
    this.textStyle,
    this.hintTextStyle,
    this.keyboardType,
    this.maxLines = 1,
    this.color = const Color(0xffFFFFFF),
    // this.decoration,
    this.isPassword = false,
    this.borderRadius = const BorderRadius.all(Radius.circular(8)),
    this.colorBorder = const Color(0xFFDFEAF2),
    this.suffixIconConstraints,
    this.onChanged,
    required this.labelText,
    this.focusNode,
  });

  final bool isPassword;
  final double heightH;
  final String hintText;
  final String? Function(String?)? validator;
  final TextEditingController? controller;
  final Widget? suffixIcon;
  final Widget? prefixIcon;
  final EdgeInsetsGeometry? contentPadding;
  final bool readOnly;
  final void Function()? onTap;
  final TextStyle? textStyle;
  final TextStyle? hintTextStyle;
  final TextInputType? keyboardType;
  final int? maxLines;
  final Color color;
  final BorderRadius borderRadius;
  final Color colorBorder;
  final BoxConstraints? suffixIconConstraints;
  // final Decoration? decoration;
  final Function(String text)? onChanged;
  final String labelText;
  final FocusNode? focusNode;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  @override
  void initState() {
    hidePassword = widget.isPassword ? true : false;
    super.initState();
  }

  bool hidePassword = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      focusNode: widget.focusNode,
      onChanged: widget.onChanged,
      scrollPadding: const EdgeInsets.only(bottom: 200),
      obscureText: hidePassword,
      enableSuggestions: !(widget.isPassword),
      autocorrect: !(widget.isPassword),
      maxLines: widget.maxLines,
      keyboardType: widget.keyboardType,
      onTapOutside: (event) => FocusManager.instance.primaryFocus?.unfocus(),
      onTap: widget.onTap,
      controller: widget.controller,
      validator: widget.validator,
      readOnly: widget.readOnly,

      enableInteractiveSelection: !widget.readOnly,
      decoration: InputDecoration(
        errorMaxLines: 5,
        filled: true,
        fillColor: widget.color,
        label: Text(
          widget.labelText,
          style: TextStyle(
            color: LoadBoardColors.neutral,
            fontSize: 12.sp,
            fontFamily: 'Manrope',
            fontWeight: FontWeight.w400,
            height: 1.33.h,
          ),
        ),
        constraints: BoxConstraints(minHeight: widget.heightH.h),
        prefixIconConstraints: BoxConstraints(),

        //isDense: true,
        contentPadding:
            widget.contentPadding ?? EdgeInsets.symmetric(vertical: 15.w),

        //prefix: Text('    '),
        hintText: widget.hintText,
        hintStyle:
            widget.hintTextStyle ??
            TextStyle(
              color: Color(0x66262D29),
              fontSize: 14.sp,
              fontFamily: 'Golos Text',
              fontWeight: FontWeight.w400,
              height: 1,
            ),
        border: OutlineInputBorder(
          borderRadius: widget.borderRadius,
          borderSide: BorderSide(
            width: 1,
            color: (widget.controller?.text.isEmpty ?? false)
                ? Colors.black
                : Colors.red,
          ),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: widget.borderRadius,
          borderSide: BorderSide(width: 1, color: widget.colorBorder),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: widget.borderRadius,
          borderSide: BorderSide(color: const Color(0xFFF83427)),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: widget.borderRadius,
          borderSide: BorderSide(width: 1, color: widget.colorBorder),
        ),

        //
        //if there is suffix
        suffixIconConstraints: widget.suffixIconConstraints,
        suffixIcon: widget.isPassword
            ? GestureDetector(
                onTap: () {
                  setState(() {
                    hidePassword = !hidePassword;
                  });
                },
                child: Icon(
                  color: Color(0xff262D29).withValues(alpha: 0.6),
                  hidePassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: 18,
                ),
              )
            : widget.suffixIcon,

        prefixIcon: widget.prefixIcon,
      ),
      style:
          widget.textStyle ??
          TextStyle(
            color: LoadBoardColors.success900,
            fontSize: 14,
            fontFamily: 'Golos Text',
            fontWeight: FontWeight.w400,
            height: 1,
          ),
    );
  }
}
