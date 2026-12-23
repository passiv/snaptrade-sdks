

# RestrictedStockUnitInstrument

A restricted stock unit (RSU) award: shares the employer delivers as the award vests. These are not shares the user owns yet. Only returned on positions.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**kind** | [**KindEnum**](#KindEnum) | Type of instrument. |  |
|**id** | **UUID** | Unique identifier for the award. It belongs to one account and stays the same across syncs. The exception is awards the institution does not tell apart (same type, symbol, grant date and grant ID), where an ID can change when one of them is removed. |  |
|**symbol** | **String** | The formatted trading symbol of the underlying security. Omitted when the award is not tied to a security SnapTrade recognizes, such as a cash-settled or private-company plan. |  [optional] |
|**rawSymbol** | **String** | The ticker or plan code the institution reports for the award. |  [optional] |
|**currency** | **String** | ISO-4217 currency code for the award. |  [optional] |
|**grantId** | **String** | The institution&#39;s identifier for the grant. It is not always unique within an account. |  [optional] |
|**grantDate** | **LocalDate** | Date the award was granted. |  [optional] |
|**underlying** | **Object** |  |  [optional] |



## Enum: KindEnum

| Name | Value |
|---- | -----|
| RESTRICTED_STOCK_UNIT | &quot;restricted_stock_unit&quot; |



