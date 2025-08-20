# weselaja_api.model.AiResults

## Load the model package
```dart
import 'package:weselaja_api/api.dart';
```

## Properties
Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**aiResultId** | **String** | ID dari AI Result | [optional] 
**merchantId** | **String** | ID dari merchant | [optional] 
**time** | [**DateTime**](DateTime.md) | Waktu deteksi anomali | [optional] 
**confidenceScore** | **double** | Tingkat keyakinan AI (0-1) | [optional] 
**acknowledged** | **bool** | Status acknowledged notifikasi anomali | [optional] 
**anomalyType** | **String** | Jenis hasil AI (deteksi anomali atau penurunan penjualan) | [optional] 
**description** | **String** | Penjelasan anomali | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


