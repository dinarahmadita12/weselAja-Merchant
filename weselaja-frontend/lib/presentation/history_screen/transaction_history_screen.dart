import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sizer/sizer.dart';
import 'package:intl/intl.dart';

import '../../services/api/transactions_service.dart';
import '../../core/app_export.dart';
import 'promo_tab.dart';
import 'ai_detection_tab.dart';

import '../../api_client/model/me_transactions_summary_get200_response.dart';
import '../../api_client/model/transactions.dart';

class TransactionHistoryScreen extends StatefulWidget {
  final int initialTabIndex;
  final int initialDateFilterIndex;
  final String? acknowledgedAiResultId;

  const TransactionHistoryScreen({
    super.key,
    this.initialTabIndex = 0,
    this.initialDateFilterIndex = 0,
    this.acknowledgedAiResultId,
  });

  @override
  State<TransactionHistoryScreen> createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TransactionsService _transactionService = TransactionsService();

  late int _selectedDateFilterIndex;
  DateTimeRange? _customDateRange;

  String totalIncome = "0";
  int totalTransactions = 0;

  List<Transactions> _transactions = [];
  bool _isLoadingTransactions = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: 3,
      vsync: this,
      initialIndex: widget.initialTabIndex,
    );

    _selectedDateFilterIndex = widget.initialDateFilterIndex;
    fetchTransactionSummary();
    _fetchTransactions();
  }

  void fetchTransactionSummary() async {
    try {
      final MeTransactionsSummaryGet200Response? result =
          await _transactionService.getTransactionSummary();

      if (result != null) {
        setState(() {
          totalIncome = result.totalIncome?.toString() ?? '0';
          totalTransactions = result.totalTransaction ?? 0;
        });
      }
    } catch (e) {
      print("Error fetching summary: $e");
    }
  }

  void _fetchTransactions() async {
    try {
      final result = await _transactionService.fetchTransactions();
      setState(() {
        _transactions = result;
        _isLoadingTransactions = false;
      });
    } catch (e) {
      print("❌ Error fetching transactions: $e");
      setState(() => _isLoadingTransactions = false);
    }
  }

  String get selectedDateText {
    final now = DateTime.now();
    DateTime start;
    DateTime end = now;

    switch (_selectedDateFilterIndex) {
      case 0:
        return DateFormat('d MMMM yyyy', 'id_ID').format(now);
      case 1:
        start = now.subtract(const Duration(days: 6));
        break;
      case 2:
        start = DateTime(now.year, now.month, 1);
        break;
      case 3:
        final threeMonthsAgo = DateTime(now.year, now.month - 2, 1);
        start = threeMonthsAgo;
        break;
      default:
        return DateFormat('d MMMM yyyy', 'id_ID').format(now);
    }

    final startText = DateFormat('d MMM yyyy', 'id_ID').format(start);
    final endText = DateFormat('d MMM yyyy', 'id_ID').format(end);
    return "$startText - $endText";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundWhite,
      appBar: AppBar(
        title: Text(
          "Riwayat",
          style: GoogleFonts.poppins(
            color: AppTheme.textPrimary,
            fontSize: 16.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: false,
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: _buildFilterTab(),
          ),
          SizedBox(height: 2.h),
          if (_tabController.index == 0)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: _buildSummaryCard(),
            ),
          if (_tabController.index == 0) SizedBox(height: 2.h),
          if (_tabController.index == 0) _buildDateFilterChips(),
          if (_tabController.index == 0) SizedBox(height: 2.h),
          Expanded(
              child: TabBarView(
            controller: _tabController,
            children: [
              _buildTransactionListView(),
              const PromoTab(),
              AiDetectionTab(
                  acknowledgedAiResultId: widget.acknowledgedAiResultId),
            ],
          )),
        ],
      ),
    );
  }

  Widget _buildTransactionListView() {
    if (_isLoadingTransactions) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_transactions.isEmpty) {
      return _buildTransactionEmptyView();
    }

    return ListView.separated(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      itemCount: _transactions.length,
      separatorBuilder: (_, __) => Divider(height: 2.h),
      itemBuilder: (context, index) {
        final tx = _transactions[index];
        final amount = tx.amount ?? 0;
        final receivedAt = tx.webhookReceivedAt?.toLocal();
        final dateStr = receivedAt != null
            ? DateFormat('d MMM yyyy, HH:mm', 'id_ID').format(receivedAt)
            : '-';

        return Padding(
          padding: EdgeInsets.symmetric(vertical: 1.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      dateStr,
                      style: GoogleFonts.poppins(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.grey[700],
                      ),
                    ),
                    SizedBox(height: 0.5.h),
                    Text(
                      tx.customerName ?? "-",
                      style: GoogleFonts.poppins(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                NumberFormat.currency(
                  locale: 'id_ID',
                  symbol: 'Rp ',
                  decimalDigits: 0,
                ).format(amount),
                style: GoogleFonts.poppins(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFilterTab() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.backgroundGray,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TabBar(
        controller: _tabController,
        onTap: (_) => setState(() {}),
        indicator: BoxDecoration(
          color: AppTheme.primaryOrange,
          borderRadius: BorderRadius.circular(12),
        ),
        labelColor: Colors.black,
        unselectedLabelColor: AppTheme.textSecondary,
        labelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
        tabs: const [
          Tab(
              child: Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                  child: Text('Transaksi'))),
          Tab(
              child: Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                  child: Text('Promo'))),
          Tab(
              child: Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
                  child: Text('Deteksi AI'))),
        ],
      ),
    );
  }

  Widget _buildSummaryCard() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 4.w),
      decoration: BoxDecoration(
        color: AppTheme.primaryOrange,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            selectedDateText,
            style: GoogleFonts.poppins(
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 2.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildSummaryItem('Total Uang Masuk',
                  'assets/images/attach_money.png', totalIncome),
              _buildSummaryItem('Total Transaksi', 'assets/images/receipt.png',
                  '$totalTransactions'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String label, String iconPath, String value) {
    final bool isMoney = label.toLowerCase().contains('uang masuk');

    return Row(
      children: [
        Image.asset(iconPath, width: 24, height: 24, color: Colors.black),
        SizedBox(width: 2.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label,
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.w500,
                )),
            Text(
              isMoney
                  ? 'Rp ${NumberFormat.decimalPattern('id_ID').format(int.tryParse(value) ?? 0)}'
                  : value,
              style: GoogleFonts.poppins(
                color: Colors.black,
                fontSize: 14.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        )
      ],
    );
  }

  Widget _buildDateFilterChips() {
    final filters = ["Hari Ini", "Minggu Ini", "Bulan Ini", "3 Bulan Terakhir"];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Row(
        children: List.generate(filters.length, (index) {
          final bool isSelected =
              (_selectedDateFilterIndex == index && index != 4) ||
                  (index == 4 && _customDateRange != null);

          return Padding(
            padding: EdgeInsets.only(right: 2.w),
            child: ChoiceChip(
              showCheckmark: false,
              label: Text(
                index == 4 && _customDateRange != null
                    ? selectedDateText
                    : filters[index],
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 10.sp,
                  color: isSelected
                      ? const Color(0xFF685531)
                      : AppTheme.textSecondary,
                ),
              ),
              selected: isSelected,
              onSelected: (_) async {
                if (index == 4) {
                  final picked = await showDateRangePicker(
                    context: context,
                    firstDate: DateTime(2024),
                    lastDate: DateTime.now(),
                    locale: const Locale('id', 'ID'),
                  );

                  if (picked != null) {
                    setState(() {
                      _customDateRange = picked;
                      _selectedDateFilterIndex = -1;
                    });
                  }
                } else {
                  setState(() {
                    _selectedDateFilterIndex = index;
                    _customDateRange = null;
                  });
                }
              },
              selectedColor: const Color(0xFFf6eee0),
              backgroundColor: AppTheme.backgroundGray,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildTransactionEmptyView() {
    return Center(
      child: Column(
        children: [
          SizedBox(height: 5.h),
          Image.asset('assets/images/empty_wallet.png', height: 15.h),
          SizedBox(height: 2.h),
          Text("Belum ada transaksi",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 14.sp,
                color: AppTheme.textPrimary,
              )),
          SizedBox(height: 1.h),
          Text(
            "Semua transaksi Anda akan muncul\ndisini setelah ada pembayaran masuk.",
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

  Widget _buildAiEmptyView() {
    return Center(
      child: Column(
        children: [
          SizedBox(height: 5.h),
          Image.asset('assets/images/ai_logo.png', height: 15.h),
          SizedBox(height: 2.h),
          Text("Belum ada aktivitas yang terdeteksi",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 14.sp,
                color: AppTheme.textPrimary,
              )),
          SizedBox(height: 1.h),
          Text(
            "WeselAja akan membantu mendeteksi\nanomaly dan penurunan penjualan saat\nada transaksi yang masuk.",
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
}
