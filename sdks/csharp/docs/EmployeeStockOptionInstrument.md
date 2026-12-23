# SnapTrade.Net.Model.EmployeeStockOptionInstrument
An employee stock option grant: the right to buy the underlying shares at `strike_price`. This is not an exchange-traded option contract. Only returned on positions.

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
**StrikePrice** | **decimal** | Price at which the award can be exercised. Omitted when the institution does not report it. | [optional] 
**ExpirationDate** | **DateTime** | Date the award expires. Omitted when the institution does not report it. | [optional] 
**TaxQualification** | **string** | US tax treatment of the option. Omitted when the institution does not report it. | [optional] 
**Underlying** | [**UnderlyingOptionInstrument**](UnderlyingOptionInstrument.md) | The underlying instrument for an option. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

