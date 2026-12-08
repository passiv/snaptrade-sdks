# ConnectionAccount

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** | Discriminator for the account kind. | 
**Id** | **string** | Unique identifier for the connected institution account. This is the UUID used to reference the account in SnapTrade. | 
**ConnectionId** | **string** | Unique identifier for the connection (brokerage_authorization_id). This is the UUID used to reference the connection in SnapTrade. | 
**Status** | Pointer to [**ConnectionAccountStatus**](ConnectionAccountStatus.md) |  | [optional] 
**DisplayName** | Pointer to **NullableString** | A display name for the account. Either assigned by the user or by the institution itself. | [optional] 
**MaskedAccountNumber** | **string** | The account number assigned by the institution, masked to the last 4 characters (e.g. &#x60;****4821&#x60;). Omitted when the institution does not provide an account number. | 
**InstitutionAccountId** | Pointer to **NullableString** | A stable and unique account identifier provided by the institution. Will be set to null if not provided. When present, can be used to check if a user has connected the same institution account across multiple connections. | [optional] 
**InstitutionId** | Pointer to **string** | Unique identifier for the institution that holds the account. | [optional] 
**OpeningDate** | Pointer to **NullableTime** | Timestamp in [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) format indicating when the account was opened at the institution. Only populated for institutions that expose this data; &#x60;null&#x60; for all other institutions. | [optional] 
**FundingDate** | Pointer to **NullableTime** | Timestamp in [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) format indicating when the account was funded. Only populated for institutions that expose this data; &#x60;null&#x60; for all other institutions. See [supported institutions](https://support.snaptrade.com/brokerages) for the full list. | [optional] 
**SyncStatus** | [**StockPlanAccountSyncStatus**](StockPlanAccountSyncStatus.md) |  | 
**RawType** | Pointer to **NullableString** | The account type as provided by the institution. | [optional] 
**CashOrMargin** | Pointer to **string** | Whether the account is a cash or margin account, normalized across institutions. - &#x60;cash&#x60;: The account cannot borrow on margin. Includes registered, retirement and employer plan accounts that can&#39;t use margin (for example TFSA, RRSP, 401(k) or ISA). - &#x60;margin&#x60;: A margin account, including portfolio margin accounts. Some institutions also report retirement accounts with limited margin (for example, trading before funds settle) as margin accounts. - &#x60;unknown&#x60;: SnapTrade doesn&#39;t have enough information to tell, or the distinction doesn&#39;t apply to the account (for example crypto accounts).  Coverage is limited for Fidelity because its API doesn&#39;t report it for every account; Fidelity accounts default to &#x60;unknown&#x60; where it can&#39;t be determined.  | [optional] 
**IsPaper** | **bool** | Indicates whether the account is a paper (simulated) trading account. | 
**NetValue** | Pointer to [**NullableStockPlanAccountNetValue**](StockPlanAccountNetValue.md) |  | [optional] 
**MinimumPaymentAmount** | Pointer to [**NullableLineOfCreditAccountMinimumPaymentAmount**](LineOfCreditAccountMinimumPaymentAmount.md) |  | [optional] 
**AvailableCredit** | Pointer to [**NullableLineOfCreditAccountAvailableCredit**](LineOfCreditAccountAvailableCredit.md) |  | [optional] 
**NextPaymentDate** | Pointer to **NullableString** | The date the account&#39;s next payment is due, in &#x60;YYYY-MM-DD&#x60; format. Omitted when no such data is available. | [optional] 
**PlanType** | Pointer to **string** | The kind of award plan the account holds, normalized across institutions. Omitted when the institution reports every plan in one account. - &#x60;restricted_stock_unit&#x60;: Restricted stock units. - &#x60;employee_stock_option&#x60;: Employee stock options. - &#x60;stock_appreciation_right&#x60;: Stock appreciation rights. - &#x60;restricted_stock_award&#x60;: Restricted stock awards. - &#x60;performance_award&#x60;: Performance awards. - &#x60;espp&#x60;: An employee stock purchase plan. - &#x60;other&#x60;: Another kind of plan.  | [optional] 
**VestedValue** | Pointer to [**NullableStockPlanAccountVestedValue**](StockPlanAccountVestedValue.md) |  | [optional] 
**UnvestedValue** | Pointer to [**NullableStockPlanAccountUnvestedValue**](StockPlanAccountUnvestedValue.md) |  | [optional] 

## Methods

### NewConnectionAccount

`func NewConnectionAccount(kind string, id string, connectionId string, maskedAccountNumber string, syncStatus StockPlanAccountSyncStatus, isPaper bool, ) *ConnectionAccount`

NewConnectionAccount instantiates a new ConnectionAccount object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewConnectionAccountWithDefaults

`func NewConnectionAccountWithDefaults() *ConnectionAccount`

NewConnectionAccountWithDefaults instantiates a new ConnectionAccount object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetKind

`func (o *ConnectionAccount) GetKind() string`

GetKind returns the Kind field if non-nil, zero value otherwise.

### GetKindOk

`func (o *ConnectionAccount) GetKindOk() (*string, bool)`

GetKindOk returns a tuple with the Kind field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetKind

`func (o *ConnectionAccount) SetKind(v string)`

SetKind sets Kind field to given value.


### GetId

`func (o *ConnectionAccount) GetId() string`

GetId returns the Id field if non-nil, zero value otherwise.

### GetIdOk

`func (o *ConnectionAccount) GetIdOk() (*string, bool)`

GetIdOk returns a tuple with the Id field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetId

`func (o *ConnectionAccount) SetId(v string)`

SetId sets Id field to given value.


### GetConnectionId

`func (o *ConnectionAccount) GetConnectionId() string`

GetConnectionId returns the ConnectionId field if non-nil, zero value otherwise.

### GetConnectionIdOk

`func (o *ConnectionAccount) GetConnectionIdOk() (*string, bool)`

GetConnectionIdOk returns a tuple with the ConnectionId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetConnectionId

`func (o *ConnectionAccount) SetConnectionId(v string)`

SetConnectionId sets ConnectionId field to given value.


### GetStatus

`func (o *ConnectionAccount) GetStatus() ConnectionAccountStatus`

GetStatus returns the Status field if non-nil, zero value otherwise.

### GetStatusOk

`func (o *ConnectionAccount) GetStatusOk() (*ConnectionAccountStatus, bool)`

GetStatusOk returns a tuple with the Status field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatus

`func (o *ConnectionAccount) SetStatus(v ConnectionAccountStatus)`

SetStatus sets Status field to given value.

### HasStatus

`func (o *ConnectionAccount) HasStatus() bool`

HasStatus returns a boolean if a field has been set.

### GetDisplayName

`func (o *ConnectionAccount) GetDisplayName() string`

GetDisplayName returns the DisplayName field if non-nil, zero value otherwise.

### GetDisplayNameOk

`func (o *ConnectionAccount) GetDisplayNameOk() (*string, bool)`

GetDisplayNameOk returns a tuple with the DisplayName field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDisplayName

`func (o *ConnectionAccount) SetDisplayName(v string)`

SetDisplayName sets DisplayName field to given value.

### HasDisplayName

`func (o *ConnectionAccount) HasDisplayName() bool`

HasDisplayName returns a boolean if a field has been set.

### SetDisplayNameNil

`func (o *ConnectionAccount) SetDisplayNameNil(b bool)`

 SetDisplayNameNil sets the value for DisplayName to be an explicit nil

### UnsetDisplayName
`func (o *ConnectionAccount) UnsetDisplayName()`

UnsetDisplayName ensures that no value is present for DisplayName, not even an explicit nil
### GetMaskedAccountNumber

`func (o *ConnectionAccount) GetMaskedAccountNumber() string`

GetMaskedAccountNumber returns the MaskedAccountNumber field if non-nil, zero value otherwise.

### GetMaskedAccountNumberOk

`func (o *ConnectionAccount) GetMaskedAccountNumberOk() (*string, bool)`

GetMaskedAccountNumberOk returns a tuple with the MaskedAccountNumber field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMaskedAccountNumber

`func (o *ConnectionAccount) SetMaskedAccountNumber(v string)`

SetMaskedAccountNumber sets MaskedAccountNumber field to given value.


### GetInstitutionAccountId

`func (o *ConnectionAccount) GetInstitutionAccountId() string`

GetInstitutionAccountId returns the InstitutionAccountId field if non-nil, zero value otherwise.

### GetInstitutionAccountIdOk

`func (o *ConnectionAccount) GetInstitutionAccountIdOk() (*string, bool)`

GetInstitutionAccountIdOk returns a tuple with the InstitutionAccountId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInstitutionAccountId

`func (o *ConnectionAccount) SetInstitutionAccountId(v string)`

SetInstitutionAccountId sets InstitutionAccountId field to given value.

### HasInstitutionAccountId

`func (o *ConnectionAccount) HasInstitutionAccountId() bool`

HasInstitutionAccountId returns a boolean if a field has been set.

### SetInstitutionAccountIdNil

`func (o *ConnectionAccount) SetInstitutionAccountIdNil(b bool)`

 SetInstitutionAccountIdNil sets the value for InstitutionAccountId to be an explicit nil

### UnsetInstitutionAccountId
`func (o *ConnectionAccount) UnsetInstitutionAccountId()`

UnsetInstitutionAccountId ensures that no value is present for InstitutionAccountId, not even an explicit nil
### GetInstitutionId

`func (o *ConnectionAccount) GetInstitutionId() string`

GetInstitutionId returns the InstitutionId field if non-nil, zero value otherwise.

### GetInstitutionIdOk

`func (o *ConnectionAccount) GetInstitutionIdOk() (*string, bool)`

GetInstitutionIdOk returns a tuple with the InstitutionId field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInstitutionId

`func (o *ConnectionAccount) SetInstitutionId(v string)`

SetInstitutionId sets InstitutionId field to given value.

### HasInstitutionId

`func (o *ConnectionAccount) HasInstitutionId() bool`

HasInstitutionId returns a boolean if a field has been set.

### GetOpeningDate

`func (o *ConnectionAccount) GetOpeningDate() time.Time`

GetOpeningDate returns the OpeningDate field if non-nil, zero value otherwise.

### GetOpeningDateOk

`func (o *ConnectionAccount) GetOpeningDateOk() (*time.Time, bool)`

GetOpeningDateOk returns a tuple with the OpeningDate field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetOpeningDate

`func (o *ConnectionAccount) SetOpeningDate(v time.Time)`

SetOpeningDate sets OpeningDate field to given value.

### HasOpeningDate

`func (o *ConnectionAccount) HasOpeningDate() bool`

HasOpeningDate returns a boolean if a field has been set.

### SetOpeningDateNil

`func (o *ConnectionAccount) SetOpeningDateNil(b bool)`

 SetOpeningDateNil sets the value for OpeningDate to be an explicit nil

### UnsetOpeningDate
`func (o *ConnectionAccount) UnsetOpeningDate()`

UnsetOpeningDate ensures that no value is present for OpeningDate, not even an explicit nil
### GetFundingDate

`func (o *ConnectionAccount) GetFundingDate() time.Time`

GetFundingDate returns the FundingDate field if non-nil, zero value otherwise.

### GetFundingDateOk

`func (o *ConnectionAccount) GetFundingDateOk() (*time.Time, bool)`

GetFundingDateOk returns a tuple with the FundingDate field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFundingDate

`func (o *ConnectionAccount) SetFundingDate(v time.Time)`

SetFundingDate sets FundingDate field to given value.

### HasFundingDate

`func (o *ConnectionAccount) HasFundingDate() bool`

HasFundingDate returns a boolean if a field has been set.

### SetFundingDateNil

`func (o *ConnectionAccount) SetFundingDateNil(b bool)`

 SetFundingDateNil sets the value for FundingDate to be an explicit nil

### UnsetFundingDate
`func (o *ConnectionAccount) UnsetFundingDate()`

UnsetFundingDate ensures that no value is present for FundingDate, not even an explicit nil
### GetSyncStatus

`func (o *ConnectionAccount) GetSyncStatus() StockPlanAccountSyncStatus`

GetSyncStatus returns the SyncStatus field if non-nil, zero value otherwise.

### GetSyncStatusOk

`func (o *ConnectionAccount) GetSyncStatusOk() (*StockPlanAccountSyncStatus, bool)`

GetSyncStatusOk returns a tuple with the SyncStatus field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSyncStatus

`func (o *ConnectionAccount) SetSyncStatus(v StockPlanAccountSyncStatus)`

SetSyncStatus sets SyncStatus field to given value.


### GetRawType

`func (o *ConnectionAccount) GetRawType() string`

GetRawType returns the RawType field if non-nil, zero value otherwise.

### GetRawTypeOk

`func (o *ConnectionAccount) GetRawTypeOk() (*string, bool)`

GetRawTypeOk returns a tuple with the RawType field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetRawType

`func (o *ConnectionAccount) SetRawType(v string)`

SetRawType sets RawType field to given value.

### HasRawType

`func (o *ConnectionAccount) HasRawType() bool`

HasRawType returns a boolean if a field has been set.

### SetRawTypeNil

`func (o *ConnectionAccount) SetRawTypeNil(b bool)`

 SetRawTypeNil sets the value for RawType to be an explicit nil

### UnsetRawType
`func (o *ConnectionAccount) UnsetRawType()`

UnsetRawType ensures that no value is present for RawType, not even an explicit nil
### GetCashOrMargin

`func (o *ConnectionAccount) GetCashOrMargin() string`

GetCashOrMargin returns the CashOrMargin field if non-nil, zero value otherwise.

### GetCashOrMarginOk

`func (o *ConnectionAccount) GetCashOrMarginOk() (*string, bool)`

GetCashOrMarginOk returns a tuple with the CashOrMargin field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetCashOrMargin

`func (o *ConnectionAccount) SetCashOrMargin(v string)`

SetCashOrMargin sets CashOrMargin field to given value.

### HasCashOrMargin

`func (o *ConnectionAccount) HasCashOrMargin() bool`

HasCashOrMargin returns a boolean if a field has been set.

### GetIsPaper

`func (o *ConnectionAccount) GetIsPaper() bool`

GetIsPaper returns the IsPaper field if non-nil, zero value otherwise.

### GetIsPaperOk

`func (o *ConnectionAccount) GetIsPaperOk() (*bool, bool)`

GetIsPaperOk returns a tuple with the IsPaper field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetIsPaper

`func (o *ConnectionAccount) SetIsPaper(v bool)`

SetIsPaper sets IsPaper field to given value.


### GetNetValue

`func (o *ConnectionAccount) GetNetValue() StockPlanAccountNetValue`

GetNetValue returns the NetValue field if non-nil, zero value otherwise.

### GetNetValueOk

`func (o *ConnectionAccount) GetNetValueOk() (*StockPlanAccountNetValue, bool)`

GetNetValueOk returns a tuple with the NetValue field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNetValue

`func (o *ConnectionAccount) SetNetValue(v StockPlanAccountNetValue)`

SetNetValue sets NetValue field to given value.

### HasNetValue

`func (o *ConnectionAccount) HasNetValue() bool`

HasNetValue returns a boolean if a field has been set.

### SetNetValueNil

`func (o *ConnectionAccount) SetNetValueNil(b bool)`

 SetNetValueNil sets the value for NetValue to be an explicit nil

### UnsetNetValue
`func (o *ConnectionAccount) UnsetNetValue()`

UnsetNetValue ensures that no value is present for NetValue, not even an explicit nil
### GetMinimumPaymentAmount

`func (o *ConnectionAccount) GetMinimumPaymentAmount() LineOfCreditAccountMinimumPaymentAmount`

GetMinimumPaymentAmount returns the MinimumPaymentAmount field if non-nil, zero value otherwise.

### GetMinimumPaymentAmountOk

`func (o *ConnectionAccount) GetMinimumPaymentAmountOk() (*LineOfCreditAccountMinimumPaymentAmount, bool)`

GetMinimumPaymentAmountOk returns a tuple with the MinimumPaymentAmount field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetMinimumPaymentAmount

`func (o *ConnectionAccount) SetMinimumPaymentAmount(v LineOfCreditAccountMinimumPaymentAmount)`

SetMinimumPaymentAmount sets MinimumPaymentAmount field to given value.

### HasMinimumPaymentAmount

`func (o *ConnectionAccount) HasMinimumPaymentAmount() bool`

HasMinimumPaymentAmount returns a boolean if a field has been set.

### SetMinimumPaymentAmountNil

`func (o *ConnectionAccount) SetMinimumPaymentAmountNil(b bool)`

 SetMinimumPaymentAmountNil sets the value for MinimumPaymentAmount to be an explicit nil

### UnsetMinimumPaymentAmount
`func (o *ConnectionAccount) UnsetMinimumPaymentAmount()`

UnsetMinimumPaymentAmount ensures that no value is present for MinimumPaymentAmount, not even an explicit nil
### GetAvailableCredit

`func (o *ConnectionAccount) GetAvailableCredit() LineOfCreditAccountAvailableCredit`

GetAvailableCredit returns the AvailableCredit field if non-nil, zero value otherwise.

### GetAvailableCreditOk

`func (o *ConnectionAccount) GetAvailableCreditOk() (*LineOfCreditAccountAvailableCredit, bool)`

GetAvailableCreditOk returns a tuple with the AvailableCredit field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetAvailableCredit

`func (o *ConnectionAccount) SetAvailableCredit(v LineOfCreditAccountAvailableCredit)`

SetAvailableCredit sets AvailableCredit field to given value.

### HasAvailableCredit

`func (o *ConnectionAccount) HasAvailableCredit() bool`

HasAvailableCredit returns a boolean if a field has been set.

### SetAvailableCreditNil

`func (o *ConnectionAccount) SetAvailableCreditNil(b bool)`

 SetAvailableCreditNil sets the value for AvailableCredit to be an explicit nil

### UnsetAvailableCredit
`func (o *ConnectionAccount) UnsetAvailableCredit()`

UnsetAvailableCredit ensures that no value is present for AvailableCredit, not even an explicit nil
### GetNextPaymentDate

`func (o *ConnectionAccount) GetNextPaymentDate() string`

GetNextPaymentDate returns the NextPaymentDate field if non-nil, zero value otherwise.

### GetNextPaymentDateOk

`func (o *ConnectionAccount) GetNextPaymentDateOk() (*string, bool)`

GetNextPaymentDateOk returns a tuple with the NextPaymentDate field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetNextPaymentDate

`func (o *ConnectionAccount) SetNextPaymentDate(v string)`

SetNextPaymentDate sets NextPaymentDate field to given value.

### HasNextPaymentDate

`func (o *ConnectionAccount) HasNextPaymentDate() bool`

HasNextPaymentDate returns a boolean if a field has been set.

### SetNextPaymentDateNil

`func (o *ConnectionAccount) SetNextPaymentDateNil(b bool)`

 SetNextPaymentDateNil sets the value for NextPaymentDate to be an explicit nil

### UnsetNextPaymentDate
`func (o *ConnectionAccount) UnsetNextPaymentDate()`

UnsetNextPaymentDate ensures that no value is present for NextPaymentDate, not even an explicit nil
### GetPlanType

`func (o *ConnectionAccount) GetPlanType() string`

GetPlanType returns the PlanType field if non-nil, zero value otherwise.

### GetPlanTypeOk

`func (o *ConnectionAccount) GetPlanTypeOk() (*string, bool)`

GetPlanTypeOk returns a tuple with the PlanType field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPlanType

`func (o *ConnectionAccount) SetPlanType(v string)`

SetPlanType sets PlanType field to given value.

### HasPlanType

`func (o *ConnectionAccount) HasPlanType() bool`

HasPlanType returns a boolean if a field has been set.

### GetVestedValue

`func (o *ConnectionAccount) GetVestedValue() StockPlanAccountVestedValue`

GetVestedValue returns the VestedValue field if non-nil, zero value otherwise.

### GetVestedValueOk

`func (o *ConnectionAccount) GetVestedValueOk() (*StockPlanAccountVestedValue, bool)`

GetVestedValueOk returns a tuple with the VestedValue field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVestedValue

`func (o *ConnectionAccount) SetVestedValue(v StockPlanAccountVestedValue)`

SetVestedValue sets VestedValue field to given value.

### HasVestedValue

`func (o *ConnectionAccount) HasVestedValue() bool`

HasVestedValue returns a boolean if a field has been set.

### SetVestedValueNil

`func (o *ConnectionAccount) SetVestedValueNil(b bool)`

 SetVestedValueNil sets the value for VestedValue to be an explicit nil

### UnsetVestedValue
`func (o *ConnectionAccount) UnsetVestedValue()`

UnsetVestedValue ensures that no value is present for VestedValue, not even an explicit nil
### GetUnvestedValue

`func (o *ConnectionAccount) GetUnvestedValue() StockPlanAccountUnvestedValue`

GetUnvestedValue returns the UnvestedValue field if non-nil, zero value otherwise.

### GetUnvestedValueOk

`func (o *ConnectionAccount) GetUnvestedValueOk() (*StockPlanAccountUnvestedValue, bool)`

GetUnvestedValueOk returns a tuple with the UnvestedValue field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUnvestedValue

`func (o *ConnectionAccount) SetUnvestedValue(v StockPlanAccountUnvestedValue)`

SetUnvestedValue sets UnvestedValue field to given value.

### HasUnvestedValue

`func (o *ConnectionAccount) HasUnvestedValue() bool`

HasUnvestedValue returns a boolean if a field has been set.

### SetUnvestedValueNil

`func (o *ConnectionAccount) SetUnvestedValueNil(b bool)`

 SetUnvestedValueNil sets the value for UnvestedValue to be an explicit nil

### UnsetUnvestedValue
`func (o *ConnectionAccount) UnsetUnvestedValue()`

UnsetUnvestedValue ensures that no value is present for UnvestedValue, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


