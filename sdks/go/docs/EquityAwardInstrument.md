# EquityAwardInstrument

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
**Underlying** | Pointer to [**UnderlyingOptionInstrument**](UnderlyingOptionInstrument.md) |  | [optional] 

## Methods

### NewEquityAwardInstrument

`func NewEquityAwardInstrument(kind string, id string, ) *EquityAwardInstrument`

NewEquityAwardInstrument instantiates a new EquityAwardInstrument object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewEquityAwardInstrumentWithDefaults

`func NewEquityAwardInstrumentWithDefaults() *EquityAwardInstrument`

NewEquityAwardInstrumentWithDefaults instantiates a new EquityAwardInstrument object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKind

`func (o *EquityAwardInstrument) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *EquityAwardInstrument) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *EquityAwardInstrument) SetKind(v string)`

SetKind sets Kind field to given value.


### GetId

`func (o *EquityAwardInstrument) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *EquityAwardInstrument) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *EquityAwardInstrument) SetId(v string)`

SetId sets Id field to given value.


### GetSymbol

`func (o *EquityAwardInstrument) GetSymbol() string`

GetSymbol returns the Symbol field if non-nil, zero value otherwise.

### GetSymbolOk

`func (o *EquityAwardInstrument) GetSymbolOk() (*string, bool)`

GetSymbolOk returns a tuple with the Symbol field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSymbol

`func (o *EquityAwardInstrument) SetSymbol(v string)`

SetSymbol sets Symbol field to given value.

### HasSymbol

`func (o *EquityAwardInstrument) HasSymbol() bool`

HasSymbol returns a boolean if a field has been set.

### GetRawSymbol

`func (o *EquityAwardInstrument) GetRawSymbol() string`

GetRawSymbol returns the RawSymbol field if non-nil, zero value otherwise.

### GetRawSymbolOk

`func (o *EquityAwardInstrument) GetRawSymbolOk() (*string, bool)`

GetRawSymbolOk returns a tuple with the RawSymbol field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRawSymbol

`func (o *EquityAwardInstrument) SetRawSymbol(v string)`

SetRawSymbol sets RawSymbol field to given value.

### HasRawSymbol

`func (o *EquityAwardInstrument) HasRawSymbol() bool`

HasRawSymbol returns a boolean if a field has been set.

### GetCurrency

`func (o *EquityAwardInstrument) GetCurrency() string`

GetCurrency returns the Currency field if non-nil, zero value otherwise.

### GetCurrencyOk

`func (o *EquityAwardInstrument) GetCurrencyOk() (*string, bool)`

GetCurrencyOk returns a tuple with the Currency field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCurrency

`func (o *EquityAwardInstrument) SetCurrency(v string)`

SetCurrency sets Currency field to given value.

### HasCurrency

`func (o *EquityAwardInstrument) HasCurrency() bool`

HasCurrency returns a boolean if a field has been set.

### GetGrantId

`func (o *EquityAwardInstrument) GetGrantId() string`

GetGrantId returns the GrantId field if non-nil, zero value otherwise.

### GetGrantIdOk

`func (o *EquityAwardInstrument) GetGrantIdOk() (*string, bool)`

GetGrantIdOk returns a tuple with the GrantId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGrantId

`func (o *EquityAwardInstrument) SetGrantId(v string)`

SetGrantId sets GrantId field to given value.

### HasGrantId

`func (o *EquityAwardInstrument) HasGrantId() bool`

HasGrantId returns a boolean if a field has been set.

### GetGrantDate

`func (o *EquityAwardInstrument) GetGrantDate() string`

GetGrantDate returns the GrantDate field if non-nil, zero value otherwise.

### GetGrantDateOk

`func (o *EquityAwardInstrument) GetGrantDateOk() (*string, bool)`

GetGrantDateOk returns a tuple with the GrantDate field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGrantDate

`func (o *EquityAwardInstrument) SetGrantDate(v string)`

SetGrantDate sets GrantDate field to given value.

### HasGrantDate

`func (o *EquityAwardInstrument) HasGrantDate() bool`

HasGrantDate returns a boolean if a field has been set.

### GetUnderlying

`func (o *EquityAwardInstrument) GetUnderlying() UnderlyingOptionInstrument`

GetUnderlying returns the Underlying field if non-nil, zero value otherwise.

### GetUnderlyingOk

`func (o *EquityAwardInstrument) GetUnderlyingOk() (*UnderlyingOptionInstrument, bool)`

GetUnderlyingOk returns a tuple with the Underlying field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUnderlying

`func (o *EquityAwardInstrument) SetUnderlying(v UnderlyingOptionInstrument)`

SetUnderlying sets Underlying field to given value.

### HasUnderlying

`func (o *EquityAwardInstrument) HasUnderlying() bool`

HasUnderlying returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


