import 'package:flutter/material.dart';
import 'package:store_app/core/styles/app_colors.dart';
import 'package:store_app/core/widgets/custom_text.dart';
import 'package:store_app/core/widgets/spacer.dart';

class CustomCardView extends StatelessWidget {
  const CustomCardView(
      {super.key,
      required this.title,
      required this.description,
      required this.imageUrl,
      required this.price});
  final String title, description, imageUrl, price;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: AppColors.kWhiteColor,
        boxShadow: [
          BoxShadow(
            color: AppColors.kPrimaryColor,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
              child: Image.network(
            imageUrl,
            width: double.infinity,
            height: 150,
            fit: BoxFit.cover,
          )),
          heightSpacer(10),
          CustomText(
            title: title,
            maxLines: 2,
            style: AppTextStyle.textPrimary14Bold,
          ),
          heightSpacer(10),
          CustomText(
              title: description,
              maxLines: 2,
              style: AppTextStyle.textBlack16W500
                  .copyWith(fontSize: 10, fontWeight: FontWeight.normal)),
          heightSpacer(20),
          CustomText(title: '\$ $price', style: AppTextStyle.textPrimary16W500),
        ],
      ),
    );
  }
}
