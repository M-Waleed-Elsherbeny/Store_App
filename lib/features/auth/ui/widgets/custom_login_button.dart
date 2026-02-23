import 'package:flutter/material.dart';
import 'package:store_app/core/styles/app_colors.dart';
import 'package:store_app/core/widgets/custom_text.dart';

class CustomLoginButton extends StatelessWidget {
  const CustomLoginButton({
    super.key,
    required this.buttonTitle,
    required this.onTap,
  });
  final String buttonTitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.kPrimaryColor,
        minimumSize: const Size(double.infinity, 50),
        elevation: 10,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        shadowColor: AppColors.kSecondaryColor,
      ),
      child: CustomText(
        title: buttonTitle,
        style: AppTextStyle.textWhite20Bold,
      ),
    );
  }
}
