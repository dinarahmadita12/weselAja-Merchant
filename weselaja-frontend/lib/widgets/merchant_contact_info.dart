import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';

class MerchantContactCard extends StatelessWidget {
  final VoidCallback onWhatsAppTap;
  final VoidCallback onEmailTap;

  const MerchantContactCard({
    super.key,
    required this.onWhatsAppTap,
    required this.onEmailTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: double.infinity,
          height: 20.h,
          child: Image.asset(
            'assets/images/tertarik.png',
            fit: BoxFit.contain,
          ),
        ),

        SizedBox(height: 2.h),

        // Info kontak
        Row(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
              ),
              padding: EdgeInsets.all(2.w),
              child: Image.asset(
                'assets/images/phone_message.png',
                width: 12.w,
                height: 12.w,
              ),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Belum Punya Akun WeselAja?',
                    style: GoogleFonts.poppins(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF1A1A1A),
                    ),
                  ),
                  SizedBox(height: 0.3.h),
                  Text(
                    'Untuk pendaftaran merchant, silakan hubungi admin melalui WhatsApp di:',
                    style: GoogleFonts.poppins(
                      fontSize: 11.sp,
                      color: const Color(0xFF1A1A1A),
                    ),
                  ),
                  SizedBox(height: 0.3.h),
                  GestureDetector(
                    onTap: onWhatsAppTap,
                    child: Text(
                      '0817398869',
                      style: GoogleFonts.poppins(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  SizedBox(height: 0.3.h),
                  Text(
                    'Atau email ke:',
                    style: GoogleFonts.poppins(
                      fontSize: 11.sp,
                      color: const Color(0xFF1A1A1A),
                    ),
                  ),
                  SizedBox(height: 0.5.h),
                  GestureDetector(
                    onTap: onEmailTap,
                    child: Text(
                      'hello@weselaja.com',
                      style: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
