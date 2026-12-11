# SnapTrade.Net.Model.IndexInstrument
Instrument metadata for a market index such as the S&P 500 (`SPX`). An index is not held directly; it appears as the underlying of index options and index CFDs. An index is calculated rather than listed, so it has no `exchange`.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** | Type of security instrument. | 
**Id** | **string** | Unique identifier for the instrument. | 
**Symbol** | **string** | The formatted symbol for the index. | 
**RawSymbol** | **string** | The raw symbol without any exchange suffix. | 
**Description** | **string** | Human-readable description of the index. | [optional] 
**Currency** | **string** | ISO-4217 currency code the index is quoted in. | [optional] 
**FigiInstrument** | [**FigiInstrumentNullable**](FigiInstrumentNullable.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

