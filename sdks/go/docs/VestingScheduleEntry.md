# VestingScheduleEntry

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Date** | Pointer to **string** | The vesting date. | [optional] 
**Status** | Pointer to **string** | State of the tranche.   - unvested   - vested   - exercisable   - exercised   - cancelled   - distributed  | [optional] 
**VestedUnits** | Pointer to **float64** | Vested units, as the institution reports them. Usually the vested units of this tranche. Some institutions instead report the award&#39;s running total as of &#x60;date&#x60;. Left out when the institution reports zero for a tranche and gives no status or unvested units to explain it. | [optional] 
**UnvestedUnits** | Pointer to **float64** | Unvested units, as the institution reports them. Some institutions report the award&#39;s remaining total as of &#x60;date&#x60;. | [optional] 
**StrikePrice** | Pointer to **float64** | Exercise price of this tranche, when it is reported per tranche. | [optional] 
**ExpirationDate** | Pointer to **string** | Last day the options or rights of this tranche can be exercised, when it is reported per tranche. An expiry that applies to the whole award is on the instrument instead. | [optional] 

## Methods

### NewVestingScheduleEntry

`func NewVestingScheduleEntry() *VestingScheduleEntry`

NewVestingScheduleEntry instantiates a new VestingScheduleEntry object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewVestingScheduleEntryWithDefaults

`func NewVestingScheduleEntryWithDefaults() *VestingScheduleEntry`

NewVestingScheduleEntryWithDefaults instantiates a new VestingScheduleEntry object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetDate

`func (o *VestingScheduleEntry) GetDate() string`

GetDate returns the Date field if non-nil, zero value otherwise.

### GetDateOk

`func (o *VestingScheduleEntry) GetDateOk() (*string, bool)`

GetDateOk returns a tuple with the Date field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetDate

`func (o *VestingScheduleEntry) SetDate(v string)`

SetDate sets Date field to given value.

### HasDate

`func (o *VestingScheduleEntry) HasDate() bool`

HasDate returns a boolean if a field has been set.

### GetStatus

`func (o *VestingScheduleEntry) GetStatus() string`

GetStatus returns the Status field if non-nil, zero value otherwise.

### GetStatusOk

`func (o *VestingScheduleEntry) GetStatusOk() (*string, bool)`

GetStatusOk returns a tuple with the Status field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatus

`func (o *VestingScheduleEntry) SetStatus(v string)`

SetStatus sets Status field to given value.

### HasStatus

`func (o *VestingScheduleEntry) HasStatus() bool`

HasStatus returns a boolean if a field has been set.

### GetVestedUnits

`func (o *VestingScheduleEntry) GetVestedUnits() float64`

GetVestedUnits returns the VestedUnits field if non-nil, zero value otherwise.

### GetVestedUnitsOk

`func (o *VestingScheduleEntry) GetVestedUnitsOk() (*float64, bool)`

GetVestedUnitsOk returns a tuple with the VestedUnits field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetVestedUnits

`func (o *VestingScheduleEntry) SetVestedUnits(v float64)`

SetVestedUnits sets VestedUnits field to given value.

### HasVestedUnits

`func (o *VestingScheduleEntry) HasVestedUnits() bool`

HasVestedUnits returns a boolean if a field has been set.

### GetUnvestedUnits

`func (o *VestingScheduleEntry) GetUnvestedUnits() float64`

GetUnvestedUnits returns the UnvestedUnits field if non-nil, zero value otherwise.

### GetUnvestedUnitsOk

`func (o *VestingScheduleEntry) GetUnvestedUnitsOk() (*float64, bool)`

GetUnvestedUnitsOk returns a tuple with the UnvestedUnits field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetUnvestedUnits

`func (o *VestingScheduleEntry) SetUnvestedUnits(v float64)`

SetUnvestedUnits sets UnvestedUnits field to given value.

### HasUnvestedUnits

`func (o *VestingScheduleEntry) HasUnvestedUnits() bool`

HasUnvestedUnits returns a boolean if a field has been set.

### GetStrikePrice

`func (o *VestingScheduleEntry) GetStrikePrice() float64`

GetStrikePrice returns the StrikePrice field if non-nil, zero value otherwise.

### GetStrikePriceOk

`func (o *VestingScheduleEntry) GetStrikePriceOk() (*float64, bool)`

GetStrikePriceOk returns a tuple with the StrikePrice field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStrikePrice

`func (o *VestingScheduleEntry) SetStrikePrice(v float64)`

SetStrikePrice sets StrikePrice field to given value.

### HasStrikePrice

`func (o *VestingScheduleEntry) HasStrikePrice() bool`

HasStrikePrice returns a boolean if a field has been set.

### GetExpirationDate

`func (o *VestingScheduleEntry) GetExpirationDate() string`

GetExpirationDate returns the ExpirationDate field if non-nil, zero value otherwise.

### GetExpirationDateOk

`func (o *VestingScheduleEntry) GetExpirationDateOk() (*string, bool)`

GetExpirationDateOk returns a tuple with the ExpirationDate field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetExpirationDate

`func (o *VestingScheduleEntry) SetExpirationDate(v string)`

SetExpirationDate sets ExpirationDate field to given value.

### HasExpirationDate

`func (o *VestingScheduleEntry) HasExpirationDate() bool`

HasExpirationDate returns a boolean if a field has been set.


[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


