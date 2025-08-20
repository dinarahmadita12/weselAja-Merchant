import 'dart:io';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:sizer/sizer.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:gallery_saver/gallery_saver.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/app_export.dart';
import '../../services/api/qris_service.dart';
import '../../api_client/model/merchant_qris.dart';

class QrisViewScreen extends StatefulWidget {
  const QrisViewScreen({super.key});

  @override
  State<QrisViewScreen> createState() => _QrisViewScreenState();
}

class _QrisViewScreenState extends State<QrisViewScreen> {
  MerchantQRIS? _qris;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchQris();
  }

  Future<void> _fetchQris() async {
    try {
      final qris = await QrisService().fetchQris();
      setState(() {
        _qris = qris;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal memuat data QRIS: $e")),
      );
    }
  }

  Future<void> saveQrToGallery(BuildContext context) async {
    if (_qris?.qrisImageUrl == null) return;

    try {
      final url = _qris!.qrisImageUrl!;
      final request = await HttpClient().getUrl(Uri.parse(url));
      final response = await request.close();

      final bytes = <int>[];
      await for (var chunk in response) {
        bytes.addAll(chunk);
      }

      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/weselaja_qr.png');
      await file.writeAsBytes(bytes);

      await GallerySaver.saveImage(file.path, albumName: "WeselAja");

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("QRIS berhasil disimpan ke galeri")),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal menyimpan QRIS: $e")),
      );
    }
  }

  Future<void> shareQrImage(BuildContext context) async {
    if (_qris?.qrisImageUrl == null) return;

    try {
      final url = _qris!.qrisImageUrl!;
      final request = await HttpClient().getUrl(Uri.parse(url));
      final response = await request.close();

      final bytes = <int>[];
      await for (var chunk in response) {
        bytes.addAll(chunk);
      }

      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/weselaja_qr_share.png');
      await file.writeAsBytes(bytes);

      await Share.shareXFiles([XFile(file.path)],
          text: 'Scan QRIS WeselAja yuk!');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal membagikan QRIS: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundWhite,
      appBar: AppBar(
        title: Text(
          'Tampilan QRIS',
          style: GoogleFonts.poppins(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppTheme.textPrimary,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _qris == null
              ? const Center(child: Text('Data QRIS tidak tersedia'))
              : SingleChildScrollView(
                  child: Column(
                    children: [
                      SizedBox(height: 2.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4.w),
                        child: Row(
                          children: [
                            _buildInactiveTab(context, "Data Usaha"),
                            SizedBox(width: 2.w),
                            _buildActiveTab("Lihat QRIS"),
                          ],
                        ),
                      ),
                      SizedBox(height: 2.h),
                      const Divider(height: 32),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 6.w),
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: const [
                            BoxShadow(color: Colors.black12, blurRadius: 6),
                          ],
                        ),
                        child: Column(
                          children: [
                            Stack(
                              alignment: Alignment.topCenter,
                              children: [
                                Image.asset(
                                  'assets/images/qris_frame2.png',
                                  width: 80.w,
                                ),
                                Positioned(
                                  top: 10.h,
                                  left: 0,
                                  right: 0,
                                  child: Column(
                                    children: [
                                      Text(
                                        _qris?.merchantName ?? '',
                                        style: GoogleFonts.poppins(
                                          fontSize: 14.sp,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                      SizedBox(height: 0.5.h),
                                      Text(
                                        'NMID : ${_qris?.qrisNmid ?? ''}',
                                        style: GoogleFonts.poppins(
                                          fontSize: 11.sp,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black87,
                                        ),
                                        textAlign: TextAlign.center,
                                      ),
                                    ],
                                  ),
                                ),
                                Positioned(
                                  bottom: 5.h,
                                  left: 0,
                                  right: 0,
                                  child: Center(
                                    child: QrImageView(
                                      data: _qris?.qrisNmid ?? 'DATA-KOSONG',
                                      version: QrVersions.auto,
                                      size: 60.w,
                                      gapless: false,
                                      backgroundColor: Colors.white,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 3.h),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        child: Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {
                                  saveQrToGallery(context);
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppTheme.primaryOrange,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  padding:
                                      EdgeInsets.symmetric(vertical: 1.8.h),
                                ),
                                child: Text(
                                  'Unduh QRIS',
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: 4.w),
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {
                                  shareQrImage(context);
                                },
                                style: OutlinedButton.styleFrom(
                                  side:
                                      BorderSide(color: AppTheme.primaryOrange),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  padding:
                                      EdgeInsets.symmetric(vertical: 1.8.h),
                                ),
                                child: Text(
                                  'Bagikan',
                                  style: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.primaryOrange,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 2.h),
                    ],
                  ),
                ),
    );
  }

  Widget _buildActiveTab(String label) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 1.2.h),
        decoration: BoxDecoration(
          color: AppTheme.primaryOrange,
          borderRadius: BorderRadius.circular(20),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12.sp,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),
    );
  }

  Widget _buildInactiveTab(BuildContext context, String label) {
    return Expanded(
      child: GestureDetector(
        onTap: () {
          Navigator.pop(context);
        },
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 1.2.h),
          decoration: BoxDecoration(
            color: AppTheme.backgroundGray,
            borderRadius: BorderRadius.circular(20),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
              color: AppTheme.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
