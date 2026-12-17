# InstrumentTradingSession

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Session** | **string** | The trading session.   - &#x60;pre_post&#x60;: Pre-market and after-hours trading.   - &#x60;overnight&#x60;: Trading between the end of after-hours and the start of pre-market.  | 
**Status** | [**NullableInstrumentTradingStatus**](InstrumentTradingStatus.md) |  | 
**Fractional** | [**NullableInstrumentTradingStatus**](InstrumentTradingStatus.md) |  | 

## Methods

### NewInstrumentTradingSession

`func NewInstrumentTradingSession(session string, status NullableInstrumentTradingStatus, fractional NullableInstrumentTradingStatus, ) *InstrumentTradingSession`

NewInstrumentTradingSession instantiates a new InstrumentTradingSession object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewInstrumentTradingSessionWithDefaults

`func NewInstrumentTradingSessionWithDefaults() *InstrumentTradingSession`

NewInstrumentTradingSessionWithDefaults instantiates a new InstrumentTradingSession object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetSession

`func (o *InstrumentTradingSession) GetSession() string`

GetSession returns the Session field if non-nil, zero value otherwise.

### GetSessionOk

`func (o *InstrumentTradingSession) GetSessionOk() (*string, bool)`

GetSessionOk returns a tuple with the Session field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetSession

`func (o *InstrumentTradingSession) SetSession(v string)`

SetSession sets Session field to given value.


### GetStatus

`func (o *InstrumentTradingSession) GetStatus() InstrumentTradingStatus`

GetStatus returns the Status field if non-nil, zero value otherwise.

### GetStatusOk

`func (o *InstrumentTradingSession) GetStatusOk() (*InstrumentTradingStatus, bool)`

GetStatusOk returns a tuple with the Status field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetStatus

`func (o *InstrumentTradingSession) SetStatus(v InstrumentTradingStatus)`

SetStatus sets Status field to given value.


### SetStatusNil

`func (o *InstrumentTradingSession) SetStatusNil(b bool)`

 SetStatusNil sets the value for Status to be an explicit nil

### UnsetStatus
`func (o *InstrumentTradingSession) UnsetStatus()`

UnsetStatus ensures that no value is present for Status, not even an explicit nil
### GetFractional

`func (o *InstrumentTradingSession) GetFractional() InstrumentTradingStatus`

GetFractional returns the Fractional field if non-nil, zero value otherwise.

### GetFractionalOk

`func (o *InstrumentTradingSession) GetFractionalOk() (*InstrumentTradingStatus, bool)`

GetFractionalOk returns a tuple with the Fractional field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetFractional

`func (o *InstrumentTradingSession) SetFractional(v InstrumentTradingStatus)`

SetFractional sets Fractional field to given value.


### SetFractionalNil

`func (o *InstrumentTradingSession) SetFractionalNil(b bool)`

 SetFractionalNil sets the value for Fractional to be an explicit nil

### UnsetFractional
`func (o *InstrumentTradingSession) UnsetFractional()`

UnsetFractional ensures that no value is present for Fractional, not even an explicit nil

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


