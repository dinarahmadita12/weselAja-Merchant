import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class EmptyTransactionWidget extends StatelessWidget {
  const EmptyTransactionWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: double.infinity,
        padding: EdgeInsets.all(4.w),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          SizedBox(height: 4.h),
          // Empty state illustration
          CustomImageWidget(
              imageUrl: '', height: 20.h, width: 20.h, fit: BoxFit.contain),
          SizedBox(height: 3.h),
          Text('Belum ada transaksi yang tercatat',
              style: GoogleFonts.inter(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary),
              textAlign: TextAlign.center),
          SizedBox(height: 1.h),
          Text('Transaksi akan muncul disini setelah\npembayaran diterima',
              style: GoogleFonts.inter(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: AppTheme.textSecondary),
              textAlign: TextAlign.center),
          SizedBox(height: 4.h),
        ]));
  }
}
