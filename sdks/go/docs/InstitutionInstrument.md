# InstitutionInstrument

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Instrument** | [**Instrument**](Instrument.md) |  | 
**Trading** | [**InstrumentTrading**](InstrumentTrading.md) |  | 

## Methods

### NewInstitutionInstrument

`func NewInstitutionInstrument(instrument Instrument, trading InstrumentTrading, ) *InstitutionInstrument`

NewInstitutionInstrument instantiates a new InstitutionInstrument object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewInstitutionInstrumentWithDefaults

`func NewInstitutionInstrumentWithDefaults() *InstitutionInstrument`

NewInstitutionInstrumentWithDefaults instantiates a new InstitutionInstrument object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetInstrument

`func (o *InstitutionInstrument) GetInstrument() Instrument`

GetInstrument returns the Instrument field if non-nil, zero value otherwise.

### GetInstrumentOk

`func (o *InstitutionInstrument) GetInstrumentOk() (*Instrument, bool)`

GetInstrumentOk returns a tuple with the Instrument field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetInstrument

`func (o *InstitutionInstrument) SetInstrument(v Instrument)`

SetInstrument sets Instrument field to given value.


### GetTrading

`func (o *InstitutionInstrument) GetTrading() InstrumentTrading`

GetTrading returns the Trading field if non-nil, zero value otherwise.

### GetTradingOk

`func (o *InstitutionInstrument) GetTradingOk() (*InstrumentTrading, bool)`

GetTradingOk returns a tuple with the Trading field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetTrading

`func (o *InstitutionInstrument) SetTrading(v InstrumentTrading)`

SetTrading sets Trading field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


