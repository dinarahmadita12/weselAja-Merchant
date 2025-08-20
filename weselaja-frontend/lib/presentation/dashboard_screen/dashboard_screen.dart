import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:intl/intl.dart';
import 'package:dio/dio.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:provider/provider.dart';

import '../../core/app_export.dart';
import './widgets/empty_transaction_widget.dart';
import './widgets/financial_summary_card_widget.dart';
import '../history_screen/transaction_history_screen.dart';
import '../profile/profile_screen.dart';

import '../../api_client/model/transactions.dart';
import '../../api_client/model/me_transactions_summary_get200_response.dart';
import '../../services/api/transactions_service.dart';
import '../../services/api/advertisements_service.dart';
import '../../api_client/model/advertisements.dart';
import '../../api_client/serializers.dart';

import '../../services/api/ai_results_service.dart';
import '../../api_client/model/ai_results.dart';
import '../../providers/acknowledged_ai_provider.dart';
import '../../services/api/profile_service.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  String merchantName = "Warung Makan Ibu Siti";
  bool isAiCardDismissed = false;
  String? lastAcknowledgedAiResultId;
  String? _acknowledgedIdFromDashboard;
  final FlutterTts flutterTts = FlutterTts();

  Future<void> _speak(String text) async {
    await flutterTts.setLanguage("id-ID");
    await flutterTts.setPitch(1.0);
    await flutterTts.setSpeechRate(0.5);
    await flutterTts.speak(text);
  }

  String get currentDate {
    final now = DateTime.now();
    return DateFormat('d MMMM yyyy', 'id_ID').format(now);
  }

  final TransactionsService transactionsService = TransactionsService();
  MeTransactionsSummaryGet200Response? summary;
  List<Transactions> latestTransactions = [];

  bool isLoadingSummary = true;
  bool isLoadingTransactions = true;

  List<Advertisements> dashboardAds = [];
  bool isLoadingAds = true;

  late Future<AiResults?> _latestAiResultFuture;

  @override
  void initState() {
    super.initState();
    fetchSummary();
    fetchAndSetLatestTransactions();
    fetchDashboardAds();
    _latestAiResultFuture = _fetchLatestAiResult();
    _loadMerchantName();
  }

  Future<void> _loadMerchantName() async {
    final profile = await ProfileService().getProfile();
    setState(() {
      merchantName = profile?.merchantName ?? 'Pengguna';
    });
  }

  Future<AiResults?> _fetchLatestAiResult() async {
    final results = await AiResultsService().fetchAiResults();
    if (results.isNotEmpty) {
      final unacknowledgedResults = results
          .where(
            (r) => (r.acknowledged != true) && (r.confidenceScore ?? 0) > 0.7,
          )
          .toList();
      if (unacknowledgedResults.isEmpty) return null;
      final anomalyResults = unacknowledgedResults
          .where((r) => r.anomalyType == AiResultsAnomalyTypeEnum.anomaly)
          .toList();
      final salesDropResults = unacknowledgedResults
          .where((r) => r.anomalyType == AiResultsAnomalyTypeEnum.salesDrop)
          .toList();
      return anomalyResults.isNotEmpty
          ? anomalyResults.first
          : (salesDropResults.isNotEmpty
              ? salesDropResults.first
              : unacknowledgedResults.first);
    }
    return null;
  }

  Future<void> fetchSummary() async {
    setState(() => isLoadingSummary = true);
    try {
      final result = await transactionsService.getTransactionSummary();
      setState(() {
        summary = result;
        isLoadingSummary = false;
      });
    } catch (e) {
      print("❌ Error fetching summary: $e");
      setState(() => isLoadingSummary = false);
    }
  }

  Future<void> fetchAndSetLatestTransactions() async {
    setState(() => isLoadingTransactions = true);
    try {
      final response = await Dio().get(
        'https://aadfd5df-6427-459d-b6ef-3ad918238b4d.mock.pstmn.io/me/transactions',
      );

      final List<dynamic> jsonList = response.data['data'];
      final transactions = jsonList
          .map((item) => standardSerializers.deserializeWith(
              Transactions.serializer, item))
          .whereType<Transactions>()
          .toList();

      // Urutkan berdasarkan waktu terbaru (webhookReceivedAt)
      transactions.sort((a, b) {
        final timeA = a.webhookReceivedAt ?? DateTime(1970);
        final timeB = b.webhookReceivedAt ?? DateTime(1970);
        return timeB.compareTo(timeA); // Descending order (terbaru dulu)
      });

      setState(() {
        latestTransactions = transactions.take(3).toList();
        isLoadingTransactions = false;
      });
    } catch (e) {
      print('❌ Error fetching latest transactions: $e');
      setState(() => isLoadingTransactions = false);
    }
  }

  Future<void> fetchDashboardAds() async {
    setState(() => isLoadingAds = true);
    try {
      final ads = await AdvertisementsService().fetchAdvertisements();
      setState(() {
        dashboardAds = ads.take(2).toList();
        isLoadingAds = false;
      });
    } catch (e) {
      print("❌ Error fetching ads: $e");
      setState(() => isLoadingAds = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundWhite,
      appBar: _buildAppBar(),
      body: RefreshIndicator(
        onRefresh: () async {
          await fetchSummary();
          await fetchAndSetLatestTransactions();
          await fetchDashboardAds();
          setState(() {
            _latestAiResultFuture = _fetchLatestAiResult();
          });
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.only(left: 4.w, right: 4.w, bottom: 4.h),
          children: [
            _buildGreetingSection(),
            _buildAiDetectionSection(),
            SizedBox(height: 3.h),
            _buildSpecialOffersSection(),
            SizedBox(height: 3.h),
            _buildFinancialSummaryCard(),
            SizedBox(height: 3.h),
            _buildTransactionHistorySection(),
            SizedBox(height: 3.h),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      automaticallyImplyLeading: false,
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
    );
  }

  Widget _buildGreetingSection() {
    return Container(
      padding: EdgeInsets.symmetric(),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Halo, $merchantName!',
                  style: GoogleFonts.poppins(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                  ),
                ),
                SizedBox(height: 0.3.h),
                Text(
                  'Bagaimana Pendapatanmu Hari Ini?',
                  style: GoogleFonts.poppins(
                    fontSize: 11.sp,
                    fontWeight: FontWeight.w400,
                    color: AppTheme.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(
              Symbols.person,
              size: 32,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfileScreen()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildAiDetectionCard({
    required String title,
    required String time,
    required String confidence,
    required String? description,
    required Future<void> Function() onDismiss,
    required AiResults aiResult,
  }) {
    final isAcknowledged = context
        .watch<AcknowledgedAiProvider>()
        .isAcknowledged(aiResult.aiResultId);
    if (isAcknowledged) return SizedBox.shrink();
    return SizedBox(
      width: double.infinity,
      child: Card(
        margin: EdgeInsets.symmetric(),
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: const BorderSide(color: Colors.red, width: 1),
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
                    child: Text(title,
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 13.sp,
                          color: AppTheme.textPrimary,
                        )),
                  ),
                ],
              ),
              SizedBox(height: 1.h),
              Text(
                description ?? '-',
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
                    "Waktu: $time",
                    style: GoogleFonts.poppins(
                      fontSize: 9.sp,
                      color: AppTheme.textSecondary,
                    ),
                  ),
                  Text(
                    'Keyakinan Sistem: $confidence',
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
                      : () async {
                          context
                              .read<AcknowledgedAiProvider>()
                              .acknowledge(aiResult.aiResultId);
                          await onDismiss();
                          DefaultTabController.of(context).animateTo(2);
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
      ),
    );
  }

  Widget _buildAiDetectionSection() {
    return FutureBuilder<AiResults?>(
      future: _latestAiResultFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Padding(
            padding: EdgeInsets.symmetric(vertical: 2.h),
            child: const Center(child: CircularProgressIndicator()),
          );
        }

        final result = snapshot.data;

        if (result == null || isAiCardDismissed) return const SizedBox();

        final formattedDate = DateFormat('d MMM yyyy, HH:mm', 'id_ID')
            .format(result.time!.toLocal());
        final confidence =
            ((result.confidenceScore ?? 0) * 100).toStringAsFixed(0);

        final title = switch (result.anomalyType) {
          AiResultsAnomalyTypeEnum.salesDrop =>
            "Penurunan Penjualan Terdeteksi",
          AiResultsAnomalyTypeEnum.anomaly => "Anomali Transaksi Terdeteksi",
          _ => "Anomali Transaksi Terdeteksi",
        };

        return Container(
          margin: EdgeInsets.only(top: 2.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Hasil Deteksi AI',
                      style: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                        padding: EdgeInsets.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TransactionHistoryScreen(
                              initialTabIndex: 2,
                              acknowledgedAiResultId:
                                  lastAcknowledgedAiResultId,
                            ),
                          ),
                        );
                      },
                      child: Text(
                        'Lihat Semua',
                        style: GoogleFonts.poppins(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.primaryOrange,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(),
                child: _buildAiDetectionCard(
                  aiResult: result,
                  title: title,
                  time: formattedDate,
                  confidence: "$confidence%",
                  description: result.description,
                  onDismiss: () async {
                    try {
                      final success = await AiResultsService()
                          .markAsAcknowledged(result.aiResultId!);
                      if (success) {
                        setState(() {
                          lastAcknowledgedAiResultId = result.aiResultId;
                          _latestAiResultFuture = _fetchLatestAiResult();
                        });
                      }
                    } catch (e) {
                      print('Error acknowledging AI result: $e');
                      setState(() => isAiCardDismissed = true);
                    }
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFinancialSummaryCard() {
    return Container(
      margin: EdgeInsets.zero,
      child: isLoadingSummary
          ? const Center(child: CircularProgressIndicator())
          : FinancialSummaryCardWidget(
              date: currentDate,
              totalIncome: (summary?.totalIncome ?? 0).toString(),
              totalTransactions: summary?.totalTransaction ?? 0,
            ),
    );
  }

  Widget _buildTransactionHistorySection() {
    return Container(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text(
              'Transaksi Terbaru',
              style: GoogleFonts.poppins(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                color: AppTheme.textPrimary,
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const TransactionHistoryScreen(initialTabIndex: 0),
                  ),
                );
              },
              child: Text(
                'Lihat Semua',
                style: GoogleFonts.poppins(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                  color: AppTheme.primaryOrange,
                ),
              ),
            ),
          ]),
          SizedBox(height: 2.h),
          if (isLoadingTransactions)
            const Center(child: CircularProgressIndicator())
          else if (latestTransactions.isEmpty)
            const EmptyTransactionWidget()
          else
            Column(
              children: [
                ...latestTransactions.map((tx) {
                  return Container(
                    margin: EdgeInsets.only(bottom: 1.5.h),
                    padding: EdgeInsets.all(3.w),
                    decoration: BoxDecoration(
                      color: AppTheme.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(Symbols.receipt_long,
                            color: AppTheme.primaryOrange),
                        SizedBox(width: 3.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                DateFormat('dd MMMM yyyy – HH.mm', 'id_ID')
                                    .format(tx.webhookReceivedAt!.toLocal()),
                                style: GoogleFonts.poppins(
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                              SizedBox(height: 0.5.h),
                              Text(
                                tx.customerName ?? '-',
                                style: GoogleFonts.poppins(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeight.w500,
                                  color: AppTheme.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ')
                              .format(tx.amount ?? 0),
                          style: GoogleFonts.poppins(
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
                // Tombol "Tampilkan lebih banyak"
                if (latestTransactions.length >= 3)
                  Container(
                    margin: EdgeInsets.only(top: 1.h),
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TransactionHistoryScreen(
                                initialTabIndex: 0),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppTheme.primaryOrange,
                        side: BorderSide(color: AppTheme.primaryOrange),
                        padding: EdgeInsets.symmetric(vertical: 2.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Tampilkan lebih banyak',
                        style: GoogleFonts.poppins(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                          color: AppTheme.primaryOrange,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildSpecialOffersSection() {
    return Container(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '#Khusus untuk Anda',
                style: GoogleFonts.poppins(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textPrimary,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const TransactionHistoryScreen(initialTabIndex: 1),
                    ),
                  );
                },
                child: Text(
                  'Lihat Semua',
                  style: GoogleFonts.poppins(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: AppTheme.primaryOrange,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 1.h),
          if (isLoadingAds)
            const Center(child: CircularProgressIndicator())
          else if (dashboardAds.isEmpty)
            const Center(child: Text("Tidak ada promo tersedia"))
          else
            SizedBox(
              height: 18.h,
              child: PageView.builder(
                  itemCount: dashboardAds.length,
                  controller: PageController(viewportFraction: 1),
                  itemBuilder: (context, index) {
                    final ad = dashboardAds[index];
                    return InkWell(
                      onTap: () async {
                        if (ad.redirectUrl != null) {
                          final uri = Uri.parse(ad.redirectUrl!);
                          if (await canLaunchUrl(uri)) {
                            await launchUrl(uri,
                                mode: LaunchMode.externalApplication);
                          }
                        }
                      },
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          ad.imageUrl ?? '',
                          fit: BoxFit.cover,
                          height: 18.h,
                          width: double.infinity,
                          errorBuilder: (_, __, ___) =>
                              const Center(child: Icon(Icons.broken_image)),
                        ),
                      ),
                    );
                  }),
            ),
        ],
      ),
    );
  }
}
