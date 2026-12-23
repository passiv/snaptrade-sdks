# SnapTrade.Net.Model.RestrictedStockUnitInstrument
A restricted stock unit (RSU) award: shares the employer delivers as the award vests. These are not shares the user owns yet. Only returned on positions.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** | Type of instrument. | 
**Id** | **string** | Unique identifier for the award. It belongs to one account and stays the same across syncs. The exception is awards the institution does not tell apart (same type, symbol, grant date and grant ID), where an ID can change when one of them is removed. | 
**Symbol** | **string** | The formatted trading symbol of the underlying security. Omitted when the award is not tied to a security SnapTrade recognizes, such as a cash-settled or private-company plan. | [optional] 
**RawSymbol** | **string** | The ticker or plan code the institution reports for the award. | [optional] 
**Currency** | **string** | ISO-4217 currency code for the award. | [optional] 
**GrantId** | **string** | The institution&#39;s identifier for the grant. It is not always unique within an account. | [optional] 
**GrantDate** | **DateTime** | Date the award was granted. | [optional] 
**Underlying** | [**UnderlyingOptionInstrument**](UnderlyingOptionInstrument.md) | The underlying instrument for an option. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

