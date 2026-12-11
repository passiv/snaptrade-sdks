# SnapTrade.Net.Model.UnderlyingCfdInstrument
The underlying instrument referenced by a CFD contract.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** | Type of security instrument. | 
**Id** | **string** | Unique identifier for the instrument. | 
**Symbol** | **string** | The formatted symbol for the index. | 
**RawSymbol** | **string** | The raw symbol without any exchange suffix. | 
**Description** | **string** | Human-readable description of the index. | [optional] 
**Currency** | **string** | ISO-4217 currency code the index is quoted in. | [optional] 
**Exchange** | **string** | Exchange MIC code or exchange code for the security. | [optional] 
**FigiInstrument** | [**FigiInstrumentNullable**](FigiInstrumentNullable.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

