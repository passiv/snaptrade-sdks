# StockPlanAccountSyncStatus

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Transactions** | Pointer to [**TransactionsStatus**](TransactionsStatus.md) |  | [optional] 
**Positions** | Pointer to **NullableTime** | Date in ISO 8601 format or null (YYYY-MM-DD HH:MM:SS.mmmmmmTZ) | [optional] 
**Balances** | Pointer to **NullableTime** | Date in ISO 8601 format or null (YYYY-MM-DD HH:MM:SS.mmmmmmTZ) | [optional] 

## Methods

### NewStockPlanAccountSyncStatus

`func NewStockPlanAccountSyncStatus() *StockPlanAccountSyncStatus`

NewStockPlanAccountSyncStatus instantiates a new StockPlanAccountSyncStatus object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewStockPlanAccountSyncStatusWithDefaults

`func NewStockPlanAccountSyncStatusWithDefaults() *StockPlanAccountSyncStatus`

NewStockPlanAccountSyncStatusWithDefaults instantiates a new StockPlanAccountSyncStatus object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetTransactions

`func (o *StockPlanAccountSyncStatus) GetTransactions() TransactionsStatus`

GetTransactions returns the Transactions field if non-nil, zero value otherwise.

### GetTransactionsOk

`func (o *StockPlanAccountSyncStatus) GetTransactionsOk() (*TransactionsStatus, bool)`

GetTransactionsOk returns a tuple with the Transactions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTransactions

`func (o *StockPlanAccountSyncStatus) SetTransactions(v TransactionsStatus)`

SetTransactions sets Transactions field to given value.

### HasTransactions

`func (o *StockPlanAccountSyncStatus) HasTransactions() bool`

HasTransactions returns a boolean if a field has been set.

### GetPositions

`func (o *StockPlanAccountSyncStatus) GetPositions() time.Time`

GetPositions returns the Positions field if non-nil, zero value otherwise.

### GetPositionsOk

`func (o *StockPlanAccountSyncStatus) GetPositionsOk() (*time.Time, bool)`

GetPositionsOk returns a tuple with the Positions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPositions

`func (o *StockPlanAccountSyncStatus) SetPositions(v time.Time)`

SetPositions sets Positions field to given value.

### HasPositions

`func (o *StockPlanAccountSyncStatus) HasPositions() bool`

HasPositions returns a boolean if a field has been set.

### SetPositionsNil

`func (o *StockPlanAccountSyncStatus) SetPositionsNil(b bool)`

 SetPositionsNil sets the value for Positions to be an explicit nil

### UnsetPositions
`func (o *StockPlanAccountSyncStatus) UnsetPositions()`

UnsetPositions ensures that no value is present for Positions, not even an explicit nil
### GetBalances

`func (o *StockPlanAccountSyncStatus) GetBalances() time.Time`

GetBalances returns the Balances field if non-nil, zero value otherwise.

### GetBalancesOk

`func (o *StockPlanAccountSyncStatus) GetBalancesOk() (*time.Time, bool)`

GetBalancesOk returns a tuple with the Balances field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetBalances

`func (o *StockPlanAccountSyncStatus) SetBalances(v time.Time)`

SetBalances sets Balances field to given value.

### HasBalances

`func (o *StockPlanAccountSyncStatus) HasBalances() bool`

HasBalances returns a boolean if a field has been set.

### SetBalancesNil

`func (o *StockPlanAccountSyncStatus) SetBalancesNil(b bool)`

 SetBalancesNil sets the value for Balances to be an explicit nil

### UnsetBalances
`func (o *StockPlanAccountSyncStatus) UnsetBalances()`

UnsetBalances ensures that no value is present for Balances, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


