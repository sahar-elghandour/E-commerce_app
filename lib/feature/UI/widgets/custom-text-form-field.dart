import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/utils/app-colors.dart';
import '../../../core/utils/app-styles.dart';

typedef OnValidator = String? Function(String?)?;
class  CustomTextFormField extends StatelessWidget {
  Color borderSideColor;
  Color fillColor;
  String? hintText;
  TextStyle? hintStyle;
  String? labelText;
  TextStyle? labelStyle;
  Widget? prefixIcon;
  Widget? suffixIcon;
  TextInputType? kerboardType;
  OnValidator validator;
  TextEditingController? controller;
  bool? obscureText;
  String? obscuringCharacter;
  int? maxLines;
  double? borderRadius;
  CustomTextFormField ({super.key,this.borderRadius,this.fillColor=AppColors.whiteColor,this.borderSideColor=AppColors.whiteColor,
    this.prefixIcon,this.suffixIcon,this.hintText,this.hintStyle,
    this.labelText,this.labelStyle,this.kerboardType,this.validator,
    required this.controller,this.obscureText=false,this.obscuringCharacter,this.maxLines});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        fillColor: fillColor,
        filled: true,
        enabledBorder: buildOutlineInputBorder(borderSideColor: borderSideColor)
        ,focusedBorder: buildOutlineInputBorder(borderSideColor: borderSideColor)
        ,errorBorder: buildOutlineInputBorder(borderSideColor:AppColors.redColor),
        focusedErrorBorder: buildOutlineInputBorder(borderSideColor: AppColors.redColor),
        errorStyle: AppStyles.med16red,
        hintText: hintText,
        hintStyle:hintStyle ?? AppStyles.med16grey ,
        labelText: labelText,
        labelStyle:labelStyle ?? AppStyles.med16white  ,
        prefixIcon:prefixIcon,
        suffixIcon: suffixIcon,
      ),keyboardType: kerboardType,
      validator: validator,
      controller: controller,
      obscureText: obscureText!,
      obscuringCharacter:obscuringCharacter ?? "." ,
      style: TextStyle(
          color:AppColors.greyColor
      ),maxLines: maxLines ??1,
    );
  }
  OutlineInputBorder buildOutlineInputBorder({ required borderSideColor}){
    return  OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRadius??22),
        borderSide: BorderSide(
            color:borderSideColor,
            width: 1.5
        )
    ) ;
  }
}
