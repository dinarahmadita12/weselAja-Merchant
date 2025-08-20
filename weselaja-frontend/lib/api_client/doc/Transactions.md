# weselaja_api.model.Transactions

## Load the model package
```dart
import 'package:weselaja_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**transactionId** | **String** | ID transaksi | [optional] 
**webhookReceivedAt** | [**DateTime**](DateTime.md) | Waktu transaksi (ISO 8601) | [optional] 
**amount** | **int** | Nominal transaksi (dalam rupiah) | [optional] 
**customerName** | **String** | nama pengirim (sementara QRIS atau sumber transfer pakai ini dulu) | [optional] 
**epayApprovalCode** | **String** | kode terakhir pembayaran | [optional] 
**description** | **String** | Deskripsi singkat transaksi | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


