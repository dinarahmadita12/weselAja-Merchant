import 'package:test/test.dart';
import '../../lib/api_client/weselaja_api.dart';

/// tests for DefaultApi
void main() {
  final instance = WeselajaApi().getDefaultApi();

  group(DefaultApi, () {
    // Ambil 3 daftar iklan untuk dashboard
    //
    //Future<MeAdvertisementsGet200Response> meAdvertisementsGet({ String sort, int limit }) async
    test('test meAdvertisementsGet', () async {
      // TODO
    });

    // Tandai anomali sebagai sudah dimengerti oleh user
    //
    // User menekan tombol \"Saya Mengerti\" pada notifikasi anomali transaksi. Status anomali akan diperbarui menjadi acknowledged
    //
    //Future<MeAiResultsAiResultIdPatch200Response> meAiResultsAiResultIdPatch(String aiResultId, MeAiResultsAiResultIdPatchRequest meAiResultsAiResultIdPatchRequest) async
    test('test meAiResultsAiResultIdPatch', () async {
      // TODO
    });

    // Ambil data yang bersifat anomali (deteksi AI dan penurunan penjualan)untuk dashboard
    //
    //Future<MeAiResultsGet200Response> meAiResultsGet() async
    test('test meAiResultsGet', () async {
      // TODO
    });

    // Ambil data profil usaha merchant
    //
    // Mengambil data profil usaha merchant berdasarkan ID merchant. Data meliputi nama usaha, jenis usaha, jam buka, email, nomor telepon, alamat lengkap, dan tautan Google Maps.
    //
    //Future<MerchantProfile> meProfileGet() async
    test('test meProfileGet', () async {
      // TODO
    });

    // Ambil data QRIS merchant
    //
    // Mengambil data QRIS merchant berdasarkan ID merchant. Data meliputi nama merchant, NMID, dan URL gambar QRIS.
    //
    //Future<MerchantQRIS> meQrisGet() async
    test('test meQrisGet', () async {
      // TODO
    });

    // Ambil daftar riwayat transaksi harian merchant
    //
    // Mengambil daftar transaksi milik merchant tertentu untuk hari ini Data yang dikembalikan meliputi waktu transaksi, nominal, metode pembayaran, dan deskripsi singkat.
    //
    //Future<MeTransactionsGet200Response> meTransactionsGet({ String sort, int limit, int offset }) async
    test('test meTransactionsGet', () async {
      // TODO
    });

    // Ambil ringkasan transaksi harian merchant
    //
    // Mengambil data ringkasan transaksi hari ini, termasuk tanggal, total uang masuk, dan total transaksi.
    //
    //Future<MeTransactionsSummaryGet200Response> meTransactionsSummaryGet({ String period }) async
    test('test meTransactionsSummaryGet', () async {
      // TODO
    });
  });
}
