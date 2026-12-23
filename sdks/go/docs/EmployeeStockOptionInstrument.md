# EmployeeStockOptionInstrument

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** | Type of instrument. | 
**Id** | **string** | Unique identifier for the award. It belongs to one account and stays the same across syncs. The exception is awards the institution does not tell apart (same type, symbol, grant date and grant ID), where an ID can change when one of them is removed. | 
**Symbol** | Pointer to **string** | The formatted trading symbol of the underlying security. Omitted when the award is not tied to a security SnapTrade recognizes, such as a cash-settled or private-company plan. | [optional] 
**RawSymbol** | Pointer to **string** | The ticker or plan code the institution reports for the award. | [optional] 
**Currency** | Pointer to **string** | ISO-4217 currency code for the award. | [optional] 
**GrantId** | Pointer to **string** | The institution&#39;s identifier for the grant. It is not always unique within an account. | [optional] 
**GrantDate** | Pointer to **string** | Date the award was granted. | [optional] 
**StrikePrice** | Pointer to **float64** | Price at which the award can be exercised. Omitted when the institution does not report it. | [optional] 
**ExpirationDate** | Pointer to **string** | Date the award expires. Omitted when the institution does not report it. | [optional] 
**TaxQualification** | Pointer to **string** | US tax treatment of the option. Omitted when the institution does not report it. | [optional] 
**Underlying** | Pointer to [**UnderlyingOptionInstrument**](UnderlyingOptionInstrument.md) |  | [optional] 

## Methods

### NewEmployeeStockOptionInstrument

`func NewEmployeeStockOptionInstrument(kind string, id string, ) *EmployeeStockOptionInstrument`

NewEmployeeStockOptionInstrument instantiates a new EmployeeStockOptionInstrument object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewEmployeeStockOptionInstrumentWithDefaults

`func NewEmployeeStockOptionInstrumentWithDefaults() *EmployeeStockOptionInstrument`

NewEmployeeStockOptionInstrumentWithDefaults instantiates a new EmployeeStockOptionInstrument object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKind

`func (o *EmployeeStockOptionInstrument) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *EmployeeStockOptionInstrument) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *EmployeeStockOptionInstrument) SetKind(v string)`

SetKind sets Kind field to given value.


### GetId

`func (o *EmployeeStockOptionInstrument) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *EmployeeStockOptionInstrument) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *EmployeeStockOptionInstrument) SetId(v string)`

SetId sets Id field to given value.


### GetSymbol

`func (o *EmployeeStockOptionInstrument) GetSymbol() string`

GetSymbol returns the Symbol field if non-nil, zero value otherwise.

### GetSymbolOk

`func (o *EmployeeStockOptionInstrument) GetSymbolOk() (*string, bool)`

GetSymbolOk returns a tuple with the Symbol field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSymbol

`func (o *EmployeeStockOptionInstrument) SetSymbol(v string)`

SetSymbol sets Symbol field to given value.

### HasSymbol

`func (o *EmployeeStockOptionInstrument) HasSymbol() bool`

HasSymbol returns a boolean if a field has been set.

### GetRawSymbol

`func (o *EmployeeStockOptionInstrument) GetRawSymbol() string`

GetRawSymbol returns the RawSymbol field if non-nil, zero value otherwise.

### GetRawSymbolOk

`func (o *EmployeeStockOptionInstrument) GetRawSymbolOk() (*string, bool)`

GetRawSymbolOk returns a tuple with the RawSymbol field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRawSymbol

`func (o *EmployeeStockOptionInstrument) SetRawSymbol(v string)`

SetRawSymbol sets RawSymbol field to given value.

### HasRawSymbol

`func (o *EmployeeStockOptionInstrument) HasRawSymbol() bool`

HasRawSymbol returns a boolean if a field has been set.

### GetCurrency

`func (o *EmployeeStockOptionInstrument) GetCurrency() string`

GetCurrency returns the Currency field if non-nil, zero value otherwise.

### GetCurrencyOk

`func (o *EmployeeStockOptionInstrument) GetCurrencyOk() (*string, bool)`

GetCurrencyOk returns a tuple with the Currency field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCurrency

`func (o *EmployeeStockOptionInstrument) SetCurrency(v string)`

SetCurrency sets Currency field to given value.

### HasCurrency

`func (o *EmployeeStockOptionInstrument) HasCurrency() bool`

HasCurrency returns a boolean if a field has been set.

### GetGrantId

`func (o *EmployeeStockOptionInstrument) GetGrantId() string`

GetGrantId returns the GrantId field if non-nil, zero value otherwise.

### GetGrantIdOk

`func (o *EmployeeStockOptionInstrument) GetGrantIdOk() (*string, bool)`

GetGrantIdOk returns a tuple with the GrantId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGrantId

`func (o *EmployeeStockOptionInstrument) SetGrantId(v string)`

SetGrantId sets GrantId field to given value.

### HasGrantId

`func (o *EmployeeStockOptionInstrument) HasGrantId() bool`

HasGrantId returns a boolean if a field has been set.

### GetGrantDate

`func (o *EmployeeStockOptionInstrument) GetGrantDate() string`

GetGrantDate returns the GrantDate field if non-nil, zero value otherwise.

### GetGrantDateOk

`func (o *EmployeeStockOptionInstrument) GetGrantDateOk() (*string, bool)`

GetGrantDateOk returns a tuple with the GrantDate field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGrantDate

`func (o *EmployeeStockOptionInstrument) SetGrantDate(v string)`

SetGrantDate sets GrantDate field to given value.

### HasGrantDate

`func (o *EmployeeStockOptionInstrument) HasGrantDate() bool`

HasGrantDate returns a boolean if a field has been set.

### GetStrikePrice

`func (o *EmployeeStockOptionInstrument) GetStrikePrice() float64`

GetStrikePrice returns the StrikePrice field if non-nil, zero value otherwise.

### GetStrikePriceOk

`func (o *EmployeeStockOptionInstrument) GetStrikePriceOk() (*float64, bool)`

GetStrikePriceOk returns a tuple with the StrikePrice field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStrikePrice

`func (o *EmployeeStockOptionInstrument) SetStrikePrice(v float64)`

SetStrikePrice sets StrikePrice field to given value.

### HasStrikePrice

`func (o *EmployeeStockOptionInstrument) HasStrikePrice() bool`

HasStrikePrice returns a boolean if a field has been set.

### GetExpirationDate

`func (o *EmployeeStockOptionInstrument) GetExpirationDate() string`

GetExpirationDate returns the ExpirationDate field if non-nil, zero value otherwise.

### GetExpirationDateOk

`func (o *EmployeeStockOptionInstrument) GetExpirationDateOk() (*string, bool)`

GetExpirationDateOk returns a tuple with the ExpirationDate field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExpirationDate

`func (o *EmployeeStockOptionInstrument) SetExpirationDate(v string)`

SetExpirationDate sets ExpirationDate field to given value.

### HasExpirationDate

`func (o *EmployeeStockOptionInstrument) HasExpirationDate() bool`

HasExpirationDate returns a boolean if a field has been set.

### GetTaxQualification

`func (o *EmployeeStockOptionInstrument) GetTaxQualification() string`

GetTaxQualification returns the TaxQualification field if non-nil, zero value otherwise.

### GetTaxQualificationOk

`func (o *EmployeeStockOptionInstrument) GetTaxQualificationOk() (*string, bool)`

GetTaxQualificationOk returns a tuple with the TaxQualification field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTaxQualification

`func (o *EmployeeStockOptionInstrument) SetTaxQualification(v string)`

SetTaxQualification sets TaxQualification field to given value.

### HasTaxQualification

`func (o *EmployeeStockOptionInstrument) HasTaxQualification() bool`

HasTaxQualification returns a boolean if a field has been set.

### GetUnderlying

`func (o *EmployeeStockOptionInstrument) GetUnderlying() UnderlyingOptionInstrument`

GetUnderlying returns the Underlying field if non-nil, zero value otherwise.

### GetUnderlyingOk

`func (o *EmployeeStockOptionInstrument) GetUnderlyingOk() (*UnderlyingOptionInstrument, bool)`

GetUnderlyingOk returns a tuple with the Underlying field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUnderlying

`func (o *EmployeeStockOptionInstrument) SetUnderlying(v UnderlyingOptionInstrument)`

SetUnderlying sets Underlying field to given value.

### HasUnderlying

`func (o *EmployeeStockOptionInstrument) HasUnderlying() bool`

HasUnderlying returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


