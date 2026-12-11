

# IndexInstrument

Instrument metadata for a market index such as the S&P 500 (`SPX`). An index is not held directly; it appears as the underlying of index options and index CFDs. An index is calculated rather than listed, so it has no `exchange`.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**kind** | [**KindEnum**](#KindEnum) | Type of security instrument. |  |
|**id** | **UUID** | Unique identifier for the instrument. |  |
|**symbol** | **String** | The formatted symbol for the index. |  |
|**rawSymbol** | **String** | The raw symbol without any exchange suffix. |  |
|**description** | **String** | Human-readable description of the index. |  [optional] |
|**currency** | **String** | ISO-4217 currency code the index is quoted in. |  [optional] |
|**figiInstrument** | [**FigiInstrumentNullable**](FigiInstrumentNullable.md) |  |  [optional] |



## Enum: KindEnum

| Name | Value |
|---- | -----|
| INDEX | &quot;index&quot; |



