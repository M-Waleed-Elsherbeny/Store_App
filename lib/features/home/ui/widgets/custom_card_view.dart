import 'package:flutter/material.dart';
import 'package:store_app/core/styles/app_colors.dart';
import 'package:store_app/core/widgets/custom_text.dart';
import 'package:store_app/core/widgets/spacer.dart';

class CustomCardView extends StatelessWidget {
  const CustomCardView({super.key});
   

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(8),
      elevation: 10,
      shadowColor: AppColors.kPrimaryColor,
      surfaceTintColor: AppColors.kSecondaryColor,
      color: AppColors.kWhiteColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Icon(
                Icons.shopping_bag,
                size: 50,
                color: AppColors.kPrimaryColor,
              ),
            ),
            heightSpacer(10),
            CustomText(
              title: 'Product Title',
              style: AppTextStyle.textBlack16W500
            ),
            heightSpacer(10),
            CustomText(
              title: 'Product desc',
              style: AppTextStyle.textBlack16W500
            ),
            CustomText(
              title: '\$ 100',
              style: AppTextStyle.textPrimary16W500
            ),
          ],
        ),
      ),
    );
    
  }
}