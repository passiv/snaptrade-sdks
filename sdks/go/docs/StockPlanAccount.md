# StockPlanAccount

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** | Discriminator for the account kind. | 
**Id** | **string** | Unique identifier for the connected institution account. This is the UUID used to reference the account in SnapTrade. | 
**ConnectionId** | **string** | Unique identifier for the connection (brokerage_authorization_id). This is the UUID used to reference the connection in SnapTrade. | 
**Status** | Pointer to [**ConnectionAccountStatus**](ConnectionAccountStatus.md) |  | [optional] 
**DisplayName** | Pointer to **NullableString** | A display name for the account. Either assigned by the user or by the institution itself. | [optional] 
**MaskedAccountNumber** | Pointer to **string** | The account number assigned by the institution, masked to the last 4 characters (e.g. &#x60;****4821&#x60;). Omitted when the institution does not provide an account number. | [optional] 
**InstitutionAccountId** | Pointer to **NullableString** | A stable and unique account identifier provided by the institution. Will be set to null if not provided. When present, can be used to check if a user has connected the same institution account across multiple connections. | [optional] 
**InstitutionId** | Pointer to **string** | Unique identifier for the institution that holds the account. | [optional] 
**OpeningDate** | Pointer to **NullableTime** | Timestamp in [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) format indicating when the account was opened at the institution. Only populated for institutions that expose this data; &#x60;null&#x60; for all other institutions. | [optional] 
**SyncStatus** | [**StockPlanAccountSyncStatus**](StockPlanAccountSyncStatus.md) |  | 
**RawType** | Pointer to **NullableString** | The account type as provided by the institution. | [optional] 
**PlanType** | Pointer to **string** | The kind of award plan the account holds, normalized across institutions. Omitted when the institution reports every plan in one account. - &#x60;restricted_stock_unit&#x60;: Restricted stock units. - &#x60;employee_stock_option&#x60;: Employee stock options. - &#x60;stock_appreciation_right&#x60;: Stock appreciation rights. - &#x60;restricted_stock_award&#x60;: Restricted stock awards. - &#x60;performance_award&#x60;: Performance awards. - &#x60;espp&#x60;: An employee stock purchase plan. - &#x60;other&#x60;: Another kind of plan.  | [optional] 
**VestedValue** | Pointer to [**NullableStockPlanAccountVestedValue**](StockPlanAccountVestedValue.md) |  | [optional] 
**UnvestedValue** | Pointer to [**NullableStockPlanAccountUnvestedValue**](StockPlanAccountUnvestedValue.md) |  | [optional] 
**NetValue** | Pointer to [**NullableStockPlanAccountNetValue**](StockPlanAccountNetValue.md) |  | [optional] 

## Methods

### NewStockPlanAccount

`func NewStockPlanAccount(kind string, id string, connectionId string, syncStatus StockPlanAccountSyncStatus, ) *StockPlanAccount`

NewStockPlanAccount instantiates a new StockPlanAccount object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewStockPlanAccountWithDefaults

`func NewStockPlanAccountWithDefaults() *StockPlanAccount`

NewStockPlanAccountWithDefaults instantiates a new StockPlanAccount object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKind

`func (o *StockPlanAccount) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *StockPlanAccount) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *StockPlanAccount) SetKind(v string)`

SetKind sets Kind field to given value.


### GetId

`func (o *StockPlanAccount) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *StockPlanAccount) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *StockPlanAccount) SetId(v string)`

SetId sets Id field to given value.


### GetConnectionId

`func (o *StockPlanAccount) GetConnectionId() string`

GetConnectionId returns the ConnectionId field if non-nil, zero value otherwise.

### GetConnectionIdOk

`func (o *StockPlanAccount) GetConnectionIdOk() (*string, bool)`

GetConnectionIdOk returns a tuple with the ConnectionId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetConnectionId

`func (o *StockPlanAccount) SetConnectionId(v string)`

SetConnectionId sets ConnectionId field to given value.


### GetStatus

`func (o *StockPlanAccount) GetStatus() ConnectionAccountStatus`

GetStatus returns the Status field if non-nil, zero value otherwise.

### GetStatusOk

`func (o *StockPlanAccount) GetStatusOk() (*ConnectionAccountStatus, bool)`

GetStatusOk returns a tuple with the Status field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatus

`func (o *StockPlanAccount) SetStatus(v ConnectionAccountStatus)`

SetStatus sets Status field to given value.

### HasStatus

`func (o *StockPlanAccount) HasStatus() bool`

HasStatus returns a boolean if a field has been set.

### GetDisplayName

`func (o *StockPlanAccount) GetDisplayName() string`

GetDisplayName returns the DisplayName field if non-nil, zero value otherwise.

### GetDisplayNameOk

`func (o *StockPlanAccount) GetDisplayNameOk() (*string, bool)`

GetDisplayNameOk returns a tuple with the DisplayName field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDisplayName

`func (o *StockPlanAccount) SetDisplayName(v string)`

SetDisplayName sets DisplayName field to given value.

### HasDisplayName

`func (o *StockPlanAccount) HasDisplayName() bool`

HasDisplayName returns a boolean if a field has been set.

### SetDisplayNameNil

`func (o *StockPlanAccount) SetDisplayNameNil(b bool)`

 SetDisplayNameNil sets the value for DisplayName to be an explicit nil

### UnsetDisplayName
`func (o *StockPlanAccount) UnsetDisplayName()`

UnsetDisplayName ensures that no value is present for DisplayName, not even an explicit nil
### GetMaskedAccountNumber

`func (o *StockPlanAccount) GetMaskedAccountNumber() string`

GetMaskedAccountNumber returns the MaskedAccountNumber field if non-nil, zero value otherwise.

### GetMaskedAccountNumberOk

`func (o *StockPlanAccount) GetMaskedAccountNumberOk() (*string, bool)`

GetMaskedAccountNumberOk returns a tuple with the MaskedAccountNumber field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMaskedAccountNumber

`func (o *StockPlanAccount) SetMaskedAccountNumber(v string)`

SetMaskedAccountNumber sets MaskedAccountNumber field to given value.

### HasMaskedAccountNumber

`func (o *StockPlanAccount) HasMaskedAccountNumber() bool`

HasMaskedAccountNumber returns a boolean if a field has been set.

### GetInstitutionAccountId

`func (o *StockPlanAccount) GetInstitutionAccountId() string`

GetInstitutionAccountId returns the InstitutionAccountId field if non-nil, zero value otherwise.

### GetInstitutionAccountIdOk

`func (o *StockPlanAccount) GetInstitutionAccountIdOk() (*string, bool)`

GetInstitutionAccountIdOk returns a tuple with the InstitutionAccountId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInstitutionAccountId

`func (o *StockPlanAccount) SetInstitutionAccountId(v string)`

SetInstitutionAccountId sets InstitutionAccountId field to given value.

### HasInstitutionAccountId

`func (o *StockPlanAccount) HasInstitutionAccountId() bool`

HasInstitutionAccountId returns a boolean if a field has been set.

### SetInstitutionAccountIdNil

`func (o *StockPlanAccount) SetInstitutionAccountIdNil(b bool)`

 SetInstitutionAccountIdNil sets the value for InstitutionAccountId to be an explicit nil

### UnsetInstitutionAccountId
`func (o *StockPlanAccount) UnsetInstitutionAccountId()`

UnsetInstitutionAccountId ensures that no value is present for InstitutionAccountId, not even an explicit nil
### GetInstitutionId

`func (o *StockPlanAccount) GetInstitutionId() string`

GetInstitutionId returns the InstitutionId field if non-nil, zero value otherwise.

### GetInstitutionIdOk

`func (o *StockPlanAccount) GetInstitutionIdOk() (*string, bool)`

GetInstitutionIdOk returns a tuple with the InstitutionId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInstitutionId

`func (o *StockPlanAccount) SetInstitutionId(v string)`

SetInstitutionId sets InstitutionId field to given value.

### HasInstitutionId

`func (o *StockPlanAccount) HasInstitutionId() bool`

HasInstitutionId returns a boolean if a field has been set.

### GetOpeningDate

`func (o *StockPlanAccount) GetOpeningDate() time.Time`

GetOpeningDate returns the OpeningDate field if non-nil, zero value otherwise.

### GetOpeningDateOk

`func (o *StockPlanAccount) GetOpeningDateOk() (*time.Time, bool)`

GetOpeningDateOk returns a tuple with the OpeningDate field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOpeningDate

`func (o *StockPlanAccount) SetOpeningDate(v time.Time)`

SetOpeningDate sets OpeningDate field to given value.

### HasOpeningDate

`func (o *StockPlanAccount) HasOpeningDate() bool`

HasOpeningDate returns a boolean if a field has been set.

### SetOpeningDateNil

`func (o *StockPlanAccount) SetOpeningDateNil(b bool)`

 SetOpeningDateNil sets the value for OpeningDate to be an explicit nil

### UnsetOpeningDate
`func (o *StockPlanAccount) UnsetOpeningDate()`

UnsetOpeningDate ensures that no value is present for OpeningDate, not even an explicit nil
### GetSyncStatus

`func (o *StockPlanAccount) GetSyncStatus() StockPlanAccountSyncStatus`

GetSyncStatus returns the SyncStatus field if non-nil, zero value otherwise.

### GetSyncStatusOk

`func (o *StockPlanAccount) GetSyncStatusOk() (*StockPlanAccountSyncStatus, bool)`

GetSyncStatusOk returns a tuple with the SyncStatus field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSyncStatus

`func (o *StockPlanAccount) SetSyncStatus(v StockPlanAccountSyncStatus)`

SetSyncStatus sets SyncStatus field to given value.


### GetRawType

`func (o *StockPlanAccount) GetRawType() string`

GetRawType returns the RawType field if non-nil, zero value otherwise.

### GetRawTypeOk

`func (o *StockPlanAccount) GetRawTypeOk() (*string, bool)`

GetRawTypeOk returns a tuple with the RawType field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRawType

`func (o *StockPlanAccount) SetRawType(v string)`

SetRawType sets RawType field to given value.

### HasRawType

`func (o *StockPlanAccount) HasRawType() bool`

HasRawType returns a boolean if a field has been set.

### SetRawTypeNil

`func (o *StockPlanAccount) SetRawTypeNil(b bool)`

 SetRawTypeNil sets the value for RawType to be an explicit nil

### UnsetRawType
`func (o *StockPlanAccount) UnsetRawType()`

UnsetRawType ensures that no value is present for RawType, not even an explicit nil
### GetPlanType

`func (o *StockPlanAccount) GetPlanType() string`

GetPlanType returns the PlanType field if non-nil, zero value otherwise.

### GetPlanTypeOk

`func (o *StockPlanAccount) GetPlanTypeOk() (*string, bool)`

GetPlanTypeOk returns a tuple with the PlanType field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPlanType

`func (o *StockPlanAccount) SetPlanType(v string)`

SetPlanType sets PlanType field to given value.

### HasPlanType

`func (o *StockPlanAccount) HasPlanType() bool`

HasPlanType returns a boolean if a field has been set.

### GetVestedValue

`func (o *StockPlanAccount) GetVestedValue() StockPlanAccountVestedValue`

GetVestedValue returns the VestedValue field if non-nil, zero value otherwise.

### GetVestedValueOk

`func (o *StockPlanAccount) GetVestedValueOk() (*StockPlanAccountVestedValue, bool)`

GetVestedValueOk returns a tuple with the VestedValue field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVestedValue

`func (o *StockPlanAccount) SetVestedValue(v StockPlanAccountVestedValue)`

SetVestedValue sets VestedValue field to given value.

### HasVestedValue

`func (o *StockPlanAccount) HasVestedValue() bool`

HasVestedValue returns a boolean if a field has been set.

### SetVestedValueNil

`func (o *StockPlanAccount) SetVestedValueNil(b bool)`

 SetVestedValueNil sets the value for VestedValue to be an explicit nil

### UnsetVestedValue
`func (o *StockPlanAccount) UnsetVestedValue()`

UnsetVestedValue ensures that no value is present for VestedValue, not even an explicit nil
### GetUnvestedValue

`func (o *StockPlanAccount) GetUnvestedValue() StockPlanAccountUnvestedValue`

GetUnvestedValue returns the UnvestedValue field if non-nil, zero value otherwise.

### GetUnvestedValueOk

`func (o *StockPlanAccount) GetUnvestedValueOk() (*StockPlanAccountUnvestedValue, bool)`

GetUnvestedValueOk returns a tuple with the UnvestedValue field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUnvestedValue

`func (o *StockPlanAccount) SetUnvestedValue(v StockPlanAccountUnvestedValue)`

SetUnvestedValue sets UnvestedValue field to given value.

### HasUnvestedValue

`func (o *StockPlanAccount) HasUnvestedValue() bool`

HasUnvestedValue returns a boolean if a field has been set.

### SetUnvestedValueNil

`func (o *StockPlanAccount) SetUnvestedValueNil(b bool)`

 SetUnvestedValueNil sets the value for UnvestedValue to be an explicit nil

### UnsetUnvestedValue
`func (o *StockPlanAccount) UnsetUnvestedValue()`

UnsetUnvestedValue ensures that no value is present for UnvestedValue, not even an explicit nil
### GetNetValue

`func (o *StockPlanAccount) GetNetValue() StockPlanAccountNetValue`

GetNetValue returns the NetValue field if non-nil, zero value otherwise.

### GetNetValueOk

`func (o *StockPlanAccount) GetNetValueOk() (*StockPlanAccountNetValue, bool)`

GetNetValueOk returns a tuple with the NetValue field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNetValue

`func (o *StockPlanAccount) SetNetValue(v StockPlanAccountNetValue)`

SetNetValue sets NetValue field to given value.

### HasNetValue

`func (o *StockPlanAccount) HasNetValue() bool`

HasNetValue returns a boolean if a field has been set.

### SetNetValueNil

`func (o *StockPlanAccount) SetNetValueNil(b bool)`

 SetNetValueNil sets the value for NetValue to be an explicit nil

### UnsetNetValue
`func (o *StockPlanAccount) UnsetNetValue()`

UnsetNetValue ensures that no value is present for NetValue, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


