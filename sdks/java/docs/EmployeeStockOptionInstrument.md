

# EmployeeStockOptionInstrument

An employee stock option grant: the right to buy the underlying shares at `strike_price`. This is not an exchange-traded option contract. Only returned on positions.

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
|**strikePrice** | **BigDecimal** | Price at which the award can be exercised. Omitted when the institution does not report it. |  [optional] |
|**expirationDate** | **LocalDate** | Date the award expires. Omitted when the institution does not report it. |  [optional] |
|**taxQualification** | [**TaxQualificationEnum**](#TaxQualificationEnum) | US tax treatment of the option. Omitted when the institution does not report it. |  [optional] |
|**underlying** | **Object** |  |  [optional] |



## Enum: KindEnum

| Name | Value |
|---- | -----|
| EMPLOYEE_STOCK_OPTION | &quot;employee_stock_option&quot; |



## Enum: TaxQualificationEnum

| Name | Value |
|---- | -----|
| INCENTIVE | &quot;incentive&quot; |
| NON_QUALIFIED | &quot;non_qualified&quot; |



