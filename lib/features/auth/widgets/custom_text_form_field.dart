import 'package:flutter/material.dart';
import 'package:store_app/core/styles/app_colors.dart';
import 'package:store_app/core/widgets/custom_text.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    this.controller,
    required this.title,
    this.suffixIcon,
    this.isPassword = false,
    this.onTapSuffixIcon,
    this.validator,
  });
  final TextEditingController? controller;
  final String title;
  final bool isPassword;
  final VoidCallback? onTapSuffixIcon;
  final IconData? suffixIcon;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: (value) {
        if (validator != null) {
          return validator!(value);
        } else if (value == null || value.isEmpty) {
          return 'The $title is required';
        }
        return null;
      },
      cursorColor: AppColors.kPrimaryColor,
      obscureText: isPassword,
      decoration: InputDecoration(
        suffixIcon: IconButton(
          onPressed: onTapSuffixIcon,
          icon: Icon(suffixIcon, color: AppColors.kPrimaryColor),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: AppColors.kPrimaryColor, width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: AppColors.kPrimaryColor, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: AppColors.kPrimaryColor, width: 2),
        ),
        label: CustomText(title: title, style: AppTextStyle.textGray14W500),
      ),
      onTapOutside: (event) => FocusScope.of(context).unfocus(),
    );
  }
}
