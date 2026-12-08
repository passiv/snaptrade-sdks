

# StockPlanAccount

An equity compensation account under a connection, holding awards such as restricted stock units, employee stock options or an employee stock purchase plan. Stock plan accounts do not place orders. `net_value` is real-time or cached depending on the caller's plan, and always cached on `AccountInformation_listAllUserAccounts`.  **Beta:** stock plan accounts are currently identified only for Fidelity and Schwab connections, and returned with this kind only for partners it has been enabled for -- please contact the SnapTrade team to enable it. Until then, these accounts are returned as `investment`. This schema may change. 

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**kind** | [**KindEnum**](#KindEnum) | Discriminator for the account kind. |  |
|**id** | [**UUID**](UUID.md) | Unique identifier for the connected institution account. This is the UUID used to reference the account in SnapTrade. |  |
|**connectionId** | **UUID** | Unique identifier for the connection (brokerage_authorization_id). This is the UUID used to reference the connection in SnapTrade. |  |
|**status** | **ConnectionAccountStatus** |  |  [optional] |
|**displayName** | **String** | A display name for the account. Either assigned by the user or by the institution itself. |  [optional] |
|**maskedAccountNumber** | **String** | The account number assigned by the institution, masked to the last 4 characters (e.g. &#x60;****4821&#x60;). Omitted when the institution does not provide an account number. |  [optional] |
|**institutionAccountId** | **String** | A stable and unique account identifier provided by the institution. Will be set to null if not provided. When present, can be used to check if a user has connected the same institution account across multiple connections. |  [optional] |
|**institutionId** | **UUID** | Unique identifier for the institution that holds the account. |  [optional] |
|**openingDate** | **OffsetDateTime** | Timestamp in [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) format indicating when the account was opened at the institution. Only populated for institutions that expose this data; &#x60;null&#x60; for all other institutions. |  [optional] |
|**syncStatus** | [**StockPlanAccountSyncStatus**](StockPlanAccountSyncStatus.md) |  |  |
|**rawType** | **String** | The account type as provided by the institution. |  [optional] |
|**planType** | [**PlanTypeEnum**](#PlanTypeEnum) | The kind of award plan the account holds, normalized across institutions. Omitted when the institution reports every plan in one account. - &#x60;restricted_stock_unit&#x60;: Restricted stock units. - &#x60;employee_stock_option&#x60;: Employee stock options. - &#x60;stock_appreciation_right&#x60;: Stock appreciation rights. - &#x60;restricted_stock_award&#x60;: Restricted stock awards. - &#x60;performance_award&#x60;: Performance awards. - &#x60;espp&#x60;: An employee stock purchase plan. - &#x60;other&#x60;: Another kind of plan.  |  [optional] |
|**vestedValue** | [**StockPlanAccountVestedValue**](StockPlanAccountVestedValue.md) |  |  [optional] |
|**unvestedValue** | [**StockPlanAccountUnvestedValue**](StockPlanAccountUnvestedValue.md) |  |  [optional] |
|**netValue** | [**StockPlanAccountNetValue**](StockPlanAccountNetValue.md) |  |  [optional] |



## Enum: KindEnum

| Name | Value |
|---- | -----|
| STOCK_PLAN | &quot;stock_plan&quot; |



## Enum: PlanTypeEnum

| Name | Value |
|---- | -----|
| RESTRICTED_STOCK_UNIT | &quot;restricted_stock_unit&quot; |
| EMPLOYEE_STOCK_OPTION | &quot;employee_stock_option&quot; |
| STOCK_APPRECIATION_RIGHT | &quot;stock_appreciation_right&quot; |
| RESTRICTED_STOCK_AWARD | &quot;restricted_stock_award&quot; |
| PERFORMANCE_AWARD | &quot;performance_award&quot; |
| ESPP | &quot;espp&quot; |
| OTHER | &quot;other&quot; |



