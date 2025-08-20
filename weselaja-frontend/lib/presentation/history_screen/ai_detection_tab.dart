import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../core/app_export.dart';
import '../../api_client/model/ai_results.dart';
import '../../services/api/ai_results_service.dart';
import '../../providers/acknowledged_ai_provider.dart';

class AiDetectionTab extends StatefulWidget {
  final String? acknowledgedAiResultId;

  const AiDetectionTab({
    super.key,
    this.acknowledgedAiResultId,
  });

  @override
  State<AiDetectionTab> createState() => _AiDetectionTabState();
}

class _AiDetectionTabState extends State<AiDetectionTab> {
  late Future<List<AiResults>> _aiResultsFuture;

  @override
  void initState() {
    super.initState();
    _aiResultsFuture = AiResultsService().fetchAiResults();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<AiResults>>(
      future: _aiResultsFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(
            child: Text(
              'Gagal memuat data deteksi AI.',
              style: GoogleFonts.poppins(fontSize: 12.sp),
            ),
          );
        }

        final results = snapshot.data ?? [];

        if (results.isEmpty) {
          return Center(
            child: Column(
              children: [
                SizedBox(height: 5.h),
                Image.asset('assets/images/ai_logo.png', height: 15.h),
                SizedBox(height: 2.h),
                Text(
                  "Belum ada aktivitas yang terdeteksi",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 14.sp,
                    color: AppTheme.textPrimary,
                  ),
                ),
                SizedBox(height: 1.h),
                Text(
                  "WeselAja akan membantu mendeteksi\nanomali dan penurunan penjualan saat\nada transaksi yang masuk.",
                  style: GoogleFonts.poppins(
                    fontSize: 12.sp,
                    color: AppTheme.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: EdgeInsets.all(4.w),
          itemCount: results.length,
          itemBuilder: (context, index) {
            final item = results[index];
            final isAcknowledged = context.watch<AcknowledgedAiProvider>().isAcknowledged(item.aiResultId);

            final dateFormatted = item.time != null
                ? DateFormat('d MMM yyyy, HH:mm', 'id_ID')
                    .format(item.time!.toLocal())
                : 'Tidak diketahui';

            final confidencePercent = item.confidenceScore != null
                ? (item.confidenceScore! * 100).toStringAsFixed(0)
                : '-';

            return Card(
              margin: EdgeInsets.only(bottom: 2.h),
              color: isAcknowledged ? Colors.grey[100] : Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: isAcknowledged ? Colors.grey : Colors.red,
                ),
              ),
              elevation: 2,
              child: Padding(
                padding: EdgeInsets.all(4.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.warning_amber_outlined, color: Colors.red),
                        SizedBox(width: 2.w),
                        Expanded(
                          child: Text(
                            item.anomalyType == AiResultsAnomalyTypeEnum.salesDrop
                                ? "Penurunan Penjualan Terdeteksi"
                                : "Anomali Transaksi Terdeteksi",
                            style: GoogleFonts.poppins(
                              fontWeight: FontWeight.w600,
                              fontSize: 12.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 1.h),
                    Text(
                      item.description ?? '-',
                      style: GoogleFonts.poppins(
                        fontSize: 11.sp,
                        color: AppTheme.textSecondary,
                      ),
                    ),
                    SizedBox(height: 1.5.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Waktu: $dateFormatted",
                          style: GoogleFonts.poppins(
                            fontSize: 9.sp,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                        Text(
                          'Keyakinan Sistem: $confidencePercent%',
                          style: GoogleFonts.poppins(
                            fontSize: 9.sp,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 1.5.h),
                    Align(
                      alignment: Alignment.centerRight,
                      child: OutlinedButton(
                        onPressed: isAcknowledged
                            ? null
                            : () {
                                context.read<AcknowledgedAiProvider>().acknowledge(item.aiResultId);
                              },
                        style: OutlinedButton.styleFrom(
                          foregroundColor: isAcknowledged ? Colors.grey : Colors.red,
                          side: BorderSide(
                            color: isAcknowledged ? Colors.grey : Colors.red,
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 4.w),
                        ),
                        child: Text(
                          'Saya Mengerti',
                          style: GoogleFonts.poppins(
                            fontSize: 10.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
