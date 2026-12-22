# InstrumentTrading

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Status** | [**NullableInstrumentTradingStatus**](InstrumentTradingStatus.md) |  | 
**Fractional** | [**NullableInstrumentTradingStatus**](InstrumentTradingStatus.md) |  | 
**Sessions** | [**[]InstrumentTradingSession**](InstrumentTradingSession.md) | Trading outside regular hours. Lists both &#x60;pre_post&#x60; and &#x60;overnight&#x60;, with &#x60;null&#x60; values where the institution doesn&#39;t tell us. Empty for crypto, mutual funds and futures, which have no separate sessions. | 

## Methods

### NewInstrumentTrading

`func NewInstrumentTrading(status NullableInstrumentTradingStatus, fractional NullableInstrumentTradingStatus, sessions []InstrumentTradingSession, ) *InstrumentTrading`

NewInstrumentTrading instantiates a new InstrumentTrading object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewInstrumentTradingWithDefaults

`func NewInstrumentTradingWithDefaults() *InstrumentTrading`

NewInstrumentTradingWithDefaults instantiates a new InstrumentTrading object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetStatus

`func (o *InstrumentTrading) GetStatus() InstrumentTradingStatus`

GetStatus returns the Status field if non-nil, zero value otherwise.

### GetStatusOk

`func (o *InstrumentTrading) GetStatusOk() (*InstrumentTradingStatus, bool)`

GetStatusOk returns a tuple with the Status field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatus

`func (o *InstrumentTrading) SetStatus(v InstrumentTradingStatus)`

SetStatus sets Status field to given value.


### SetStatusNil

`func (o *InstrumentTrading) SetStatusNil(b bool)`

 SetStatusNil sets the value for Status to be an explicit nil

### UnsetStatus
`func (o *InstrumentTrading) UnsetStatus()`

UnsetStatus ensures that no value is present for Status, not even an explicit nil
### GetFractional

`func (o *InstrumentTrading) GetFractional() InstrumentTradingStatus`

GetFractional returns the Fractional field if non-nil, zero value otherwise.

### GetFractionalOk

`func (o *InstrumentTrading) GetFractionalOk() (*InstrumentTradingStatus, bool)`

GetFractionalOk returns a tuple with the Fractional field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFractional

`func (o *InstrumentTrading) SetFractional(v InstrumentTradingStatus)`

SetFractional sets Fractional field to given value.


### SetFractionalNil

`func (o *InstrumentTrading) SetFractionalNil(b bool)`

 SetFractionalNil sets the value for Fractional to be an explicit nil

### UnsetFractional
`func (o *InstrumentTrading) UnsetFractional()`

UnsetFractional ensures that no value is present for Fractional, not even an explicit nil
### GetSessions

`func (o *InstrumentTrading) GetSessions() []InstrumentTradingSession`

GetSessions returns the Sessions field if non-nil, zero value otherwise.

### GetSessionsOk

`func (o *InstrumentTrading) GetSessionsOk() (*[]InstrumentTradingSession, bool)`

GetSessionsOk returns a tuple with the Sessions field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSessions

`func (o *InstrumentTrading) SetSessions(v []InstrumentTradingSession)`

SetSessions sets Sessions field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


