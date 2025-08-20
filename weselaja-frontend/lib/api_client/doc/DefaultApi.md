# weselaja_api.api.DefaultApi

## Load the API package
```dart
import 'package:weselaja_api/api.dart';
```

All URIs are relative to *https://api.weselaja.com/v1*

Method | HTTP request | Description
------------- | ------------- | -------------
[**meAdvertisementsGet**](DefaultApi.md#meadvertisementsget) | **GET** /me/advertisements | Ambil 3 daftar iklan untuk dashboard
[**meAiResultsAiResultIdPatch**](DefaultApi.md#meairesultsairesultidpatch) | **PATCH** /me/ai-results/{aiResultId} | Tandai anomali sebagai sudah dimengerti oleh user
[**meAiResultsGet**](DefaultApi.md#meairesultsget) | **GET** /me/ai-results | Ambil data yang bersifat anomali (deteksi AI dan penurunan penjualan)untuk dashboard
[**meProfileGet**](DefaultApi.md#meprofileget) | **GET** /me/profile | Ambil data profil usaha merchant
[**meQrisGet**](DefaultApi.md#meqrisget) | **GET** /me/qris | Ambil data QRIS merchant
[**meTransactionsGet**](DefaultApi.md#metransactionsget) | **GET** /me/transactions | Ambil daftar riwayat transaksi harian merchant
[**meTransactionsSummaryGet**](DefaultApi.md#metransactionssummaryget) | **GET** /me/transactions/summary | Ambil ringkasan transaksi harian merchant


# **meAdvertisementsGet**
> MeAdvertisementsGet200Response meAdvertisementsGet(sort, limit)

Ambil 3 daftar iklan untuk dashboard

### Example
```dart
import 'package:weselaja_api/api.dart';

final api = WeselajaApi().getDefaultApi();
final String sort = sort_example; // String | Urutan data iklan, 'desc' untuk terbaru ke terlama, 'asc' untuk terlama ke terbaru.
final int limit = 56; // int | Jumlah iklan yang diambil per request (misal: 3 untuk dashboard).

try {
    final response = api.meAdvertisementsGet(sort, limit);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->meAdvertisementsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **sort** | **String**| Urutan data iklan, 'desc' untuk terbaru ke terlama, 'asc' untuk terlama ke terbaru. | [optional] [default to 'desc']
 **limit** | **int**| Jumlah iklan yang diambil per request (misal: 3 untuk dashboard). | [optional] 

### Return type

[**MeAdvertisementsGet200Response**](MeAdvertisementsGet200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **meAiResultsAiResultIdPatch**
> MeAiResultsAiResultIdPatch200Response meAiResultsAiResultIdPatch(aiResultId, meAiResultsAiResultIdPatchRequest)

Tandai anomali sebagai sudah dimengerti oleh user

User menekan tombol \"Saya Mengerti\" pada notifikasi anomali transaksi. Status anomali akan diperbarui menjadi acknowledged  

### Example
```dart
import 'package:weselaja_api/api.dart';

final api = WeselajaApi().getDefaultApi();
final String aiResultId = aiResultId_example; // String | ID anomali yang ingin diubah status acknowledged-nya
final MeAiResultsAiResultIdPatchRequest meAiResultsAiResultIdPatchRequest = ; // MeAiResultsAiResultIdPatchRequest | 

try {
    final response = api.meAiResultsAiResultIdPatch(aiResultId, meAiResultsAiResultIdPatchRequest);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->meAiResultsAiResultIdPatch: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **aiResultId** | **String**| ID anomali yang ingin diubah status acknowledged-nya | 
 **meAiResultsAiResultIdPatchRequest** | [**MeAiResultsAiResultIdPatchRequest**](MeAiResultsAiResultIdPatchRequest.md)|  | 

### Return type

[**MeAiResultsAiResultIdPatch200Response**](MeAiResultsAiResultIdPatch200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **meAiResultsGet**
> MeAiResultsGet200Response meAiResultsGet()

Ambil data yang bersifat anomali (deteksi AI dan penurunan penjualan)untuk dashboard

### Example
```dart
import 'package:weselaja_api/api.dart';

final api = WeselajaApi().getDefaultApi();

try {
    final response = api.meAiResultsGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->meAiResultsGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**MeAiResultsGet200Response**](MeAiResultsGet200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **meProfileGet**
> MerchantProfile meProfileGet()

Ambil data profil usaha merchant

Mengambil data profil usaha merchant berdasarkan ID merchant. Data meliputi nama usaha, jenis usaha, jam buka, email, nomor telepon, alamat lengkap, dan tautan Google Maps. 

### Example
```dart
import 'package:weselaja_api/api.dart';

final api = WeselajaApi().getDefaultApi();

try {
    final response = api.meProfileGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->meProfileGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**MerchantProfile**](MerchantProfile.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **meQrisGet**
> MerchantQRIS meQrisGet()

Ambil data QRIS merchant

Mengambil data QRIS merchant berdasarkan ID merchant. Data meliputi nama merchant, NMID, dan URL gambar QRIS. 

### Example
```dart
import 'package:weselaja_api/api.dart';

final api = WeselajaApi().getDefaultApi();

try {
    final response = api.meQrisGet();
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->meQrisGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**MerchantQRIS**](MerchantQRIS.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **meTransactionsGet**
> MeTransactionsGet200Response meTransactionsGet(sort, limit, offset)

Ambil daftar riwayat transaksi harian merchant

Mengambil daftar transaksi milik merchant tertentu untuk hari ini Data yang dikembalikan meliputi waktu transaksi, nominal, metode pembayaran, dan deskripsi singkat. 

### Example
```dart
import 'package:weselaja_api/api.dart';

final api = WeselajaApi().getDefaultApi();
final String sort = sort_example; // String | Urutan data transaksi, 'desc' untuk terbaru ke terlama, 'asc' untuk terlama ke terbaru.
final int limit = 56; // int | Jumlah transaksi yang diambil per request.
final int offset = 56; // int | Jumlah data yang dilewati dari awal daftar.

try {
    final response = api.meTransactionsGet(sort, limit, offset);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->meTransactionsGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **sort** | **String**| Urutan data transaksi, 'desc' untuk terbaru ke terlama, 'asc' untuk terlama ke terbaru. | [optional] [default to 'desc']
 **limit** | **int**| Jumlah transaksi yang diambil per request. | [optional] [default to 5]
 **offset** | **int**| Jumlah data yang dilewati dari awal daftar. | [optional] [default to 0]

### Return type

[**MeTransactionsGet200Response**](MeTransactionsGet200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **meTransactionsSummaryGet**
> MeTransactionsSummaryGet200Response meTransactionsSummaryGet(period)

Ambil ringkasan transaksi harian merchant

Mengambil data ringkasan transaksi hari ini, termasuk tanggal, total uang masuk, dan total transaksi.

### Example
```dart
import 'package:weselaja_api/api.dart';

final api = WeselajaApi().getDefaultApi();
final String period = period_example; // String | Urutan data transaksi berdasarkan periode hari ini, minggu ini, bulan ini, dan 3 bulan terakhir

try {
    final response = api.meTransactionsSummaryGet(period);
    print(response);
} catch on DioException (e) {
    print('Exception when calling DefaultApi->meTransactionsSummaryGet: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **period** | **String**| Urutan data transaksi berdasarkan periode hari ini, minggu ini, bulan ini, dan 3 bulan terakhir | [optional] [default to 'today']

### Return type

[**MeTransactionsSummaryGet200Response**](MeTransactionsSummaryGet200Response.md)

### Authorization

[BearerAuth](../README.md#BearerAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

