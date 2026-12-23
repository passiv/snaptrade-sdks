# SnapTrade.Net.Model.InstrumentNullable
Instrument metadata for a V2 position. Use `kind` to determine which schema is present.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** | Type of instrument. | 
**Id** | **string** | Unique identifier for the award. It belongs to one account and stays the same across syncs. The exception is awards the institution does not tell apart (same type, symbol, grant date and grant ID), where an ID can change when one of them is removed. | 
**Symbol** | **string** | The formatted trading symbol of the underlying security. Omitted when the award is not tied to a security SnapTrade recognizes, such as a cash-settled or private-company plan. | 
**RawSymbol** | **string** | The ticker or plan code the institution reports for the award. | 
**Description** | **string** | Human-readable description of the index. | [optional] 
**Currency** | **string** | ISO-4217 currency code for the award. | [optional] 
**Exchange** | **string** | Exchange MIC code or exchange code for the security. | [optional] 
**FigiInstrument** | [**FigiInstrumentNullable**](FigiInstrumentNullable.md) |  | [optional] 
**OptionType** | **string** | Whether the contract is a call or put. | 
**StrikePrice** | **decimal** | Price at which the award can be exercised. Omitted when the institution does not report it. | 
**ExpirationDate** | **DateTime** | Date the award expires. Omitted when the institution does not report it. | 
**Multiplier** | **decimal?** | Notional multiplier for the option contract. | 
**Underlying** | [**UnderlyingOptionInstrument**](UnderlyingOptionInstrument.md) | The underlying instrument for an option. | 
**RootSymbol** | **string** | Root symbol for the future contract. | 
**ExpirationCode** | **string** | Exchange expiration code for the contract. | 
**UnderlyingInstrument** | [**UnderlyingTokenizedAssetInstrument**](UnderlyingTokenizedAssetInstrument.md) | The listed stock or ETF underlying a tokenized asset. | 
**Code** | **string** | ISO-4217 code of the currency. | 
**GrantId** | **string** | The institution&#39;s identifier for the grant. It is not always unique within an account. | [optional] 
**GrantDate** | **DateTime** | Date the award was granted. | [optional] 
**TaxQualification** | **string** | US tax treatment of the option. Omitted when the institution does not report it. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

