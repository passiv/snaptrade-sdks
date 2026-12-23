# RestrictedStockUnitInstrument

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

### NewRestrictedStockUnitInstrument

`func NewRestrictedStockUnitInstrument(kind string, id string, ) *RestrictedStockUnitInstrument`

NewRestrictedStockUnitInstrument instantiates a new RestrictedStockUnitInstrument object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewRestrictedStockUnitInstrumentWithDefaults

`func NewRestrictedStockUnitInstrumentWithDefaults() *RestrictedStockUnitInstrument`

NewRestrictedStockUnitInstrumentWithDefaults instantiates a new RestrictedStockUnitInstrument object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKind

`func (o *RestrictedStockUnitInstrument) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *RestrictedStockUnitInstrument) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *RestrictedStockUnitInstrument) SetKind(v string)`

SetKind sets Kind field to given value.


### GetId

`func (o *RestrictedStockUnitInstrument) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *RestrictedStockUnitInstrument) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *RestrictedStockUnitInstrument) SetId(v string)`

SetId sets Id field to given value.


### GetSymbol

`func (o *RestrictedStockUnitInstrument) GetSymbol() string`

GetSymbol returns the Symbol field if non-nil, zero value otherwise.

### GetSymbolOk

`func (o *RestrictedStockUnitInstrument) GetSymbolOk() (*string, bool)`

GetSymbolOk returns a tuple with the Symbol field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSymbol

`func (o *RestrictedStockUnitInstrument) SetSymbol(v string)`

SetSymbol sets Symbol field to given value.

### HasSymbol

`func (o *RestrictedStockUnitInstrument) HasSymbol() bool`

HasSymbol returns a boolean if a field has been set.

### GetRawSymbol

`func (o *RestrictedStockUnitInstrument) GetRawSymbol() string`

GetRawSymbol returns the RawSymbol field if non-nil, zero value otherwise.

### GetRawSymbolOk

`func (o *RestrictedStockUnitInstrument) GetRawSymbolOk() (*string, bool)`

GetRawSymbolOk returns a tuple with the RawSymbol field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRawSymbol

`func (o *RestrictedStockUnitInstrument) SetRawSymbol(v string)`

SetRawSymbol sets RawSymbol field to given value.

### HasRawSymbol

`func (o *RestrictedStockUnitInstrument) HasRawSymbol() bool`

HasRawSymbol returns a boolean if a field has been set.

### GetCurrency

`func (o *RestrictedStockUnitInstrument) GetCurrency() string`

GetCurrency returns the Currency field if non-nil, zero value otherwise.

### GetCurrencyOk

`func (o *RestrictedStockUnitInstrument) GetCurrencyOk() (*string, bool)`

GetCurrencyOk returns a tuple with the Currency field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCurrency

`func (o *RestrictedStockUnitInstrument) SetCurrency(v string)`

SetCurrency sets Currency field to given value.

### HasCurrency

`func (o *RestrictedStockUnitInstrument) HasCurrency() bool`

HasCurrency returns a boolean if a field has been set.

### GetGrantId

`func (o *RestrictedStockUnitInstrument) GetGrantId() string`

GetGrantId returns the GrantId field if non-nil, zero value otherwise.

### GetGrantIdOk

`func (o *RestrictedStockUnitInstrument) GetGrantIdOk() (*string, bool)`

GetGrantIdOk returns a tuple with the GrantId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGrantId

`func (o *RestrictedStockUnitInstrument) SetGrantId(v string)`

SetGrantId sets GrantId field to given value.

### HasGrantId

`func (o *RestrictedStockUnitInstrument) HasGrantId() bool`

HasGrantId returns a boolean if a field has been set.

### GetGrantDate

`func (o *RestrictedStockUnitInstrument) GetGrantDate() string`

GetGrantDate returns the GrantDate field if non-nil, zero value otherwise.

### GetGrantDateOk

`func (o *RestrictedStockUnitInstrument) GetGrantDateOk() (*string, bool)`

GetGrantDateOk returns a tuple with the GrantDate field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetGrantDate

`func (o *RestrictedStockUnitInstrument) SetGrantDate(v string)`

SetGrantDate sets GrantDate field to given value.

### HasGrantDate

`func (o *RestrictedStockUnitInstrument) HasGrantDate() bool`

HasGrantDate returns a boolean if a field has been set.

### GetUnderlying

`func (o *RestrictedStockUnitInstrument) GetUnderlying() UnderlyingOptionInstrument`

GetUnderlying returns the Underlying field if non-nil, zero value otherwise.

### GetUnderlyingOk

`func (o *RestrictedStockUnitInstrument) GetUnderlyingOk() (*UnderlyingOptionInstrument, bool)`

GetUnderlyingOk returns a tuple with the Underlying field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUnderlying

`func (o *RestrictedStockUnitInstrument) SetUnderlying(v UnderlyingOptionInstrument)`

SetUnderlying sets Underlying field to given value.

### HasUnderlying

`func (o *RestrictedStockUnitInstrument) HasUnderlying() bool`

HasUnderlying returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


