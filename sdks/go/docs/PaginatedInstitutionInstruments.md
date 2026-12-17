# PaginatedInstitutionInstruments

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Data** | [**[]InstitutionInstrument**](InstitutionInstrument.md) |  | 
**Pagination** | [**PaginationDetails**](PaginationDetails.md) |  | 

## Methods

### NewPaginatedInstitutionInstruments

`func NewPaginatedInstitutionInstruments(data []InstitutionInstrument, pagination PaginationDetails, ) *PaginatedInstitutionInstruments`

NewPaginatedInstitutionInstruments instantiates a new PaginatedInstitutionInstruments object
This constructor will assign default values to properties that have it defined,
and makes sure properties required by API are set, but the set of arguments
will change when the set of required properties is changed

### NewPaginatedInstitutionInstrumentsWithDefaults

`func NewPaginatedInstitutionInstrumentsWithDefaults() *PaginatedInstitutionInstruments`

NewPaginatedInstitutionInstrumentsWithDefaults instantiates a new PaginatedInstitutionInstruments object
This constructor will only assign default values to properties that have it defined,
but it doesn't guarantee that properties required by API are set

### GetData

`func (o *PaginatedInstitutionInstruments) GetData() []InstitutionInstrument`

GetData returns the Data field if non-nil, zero value otherwise.

### GetDataOk

`func (o *PaginatedInstitutionInstruments) GetDataOk() (*[]InstitutionInstrument, bool)`

GetDataOk returns a tuple with the Data field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetData

`func (o *PaginatedInstitutionInstruments) SetData(v []InstitutionInstrument)`

SetData sets Data field to given value.


### GetPagination

`func (o *PaginatedInstitutionInstruments) GetPagination() PaginationDetails`

GetPagination returns the Pagination field if non-nil, zero value otherwise.

### GetPaginationOk

`func (o *PaginatedInstitutionInstruments) GetPaginationOk() (*PaginationDetails, bool)`

GetPaginationOk returns a tuple with the Pagination field if it's non-nil, zero value otherwise
and a boolean to check if the value has been set.

### SetPagination

`func (o *PaginatedInstitutionInstruments) SetPagination(v PaginationDetails)`

SetPagination sets Pagination field to given value.



[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)


