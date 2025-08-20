import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class MerchantInfoCard extends StatelessWidget {
  const MerchantInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 20.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.grey.shade200,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.asset(
          'assets/images/merchant_info.png',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
