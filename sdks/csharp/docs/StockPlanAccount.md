# SnapTrade.Net.Model.StockPlanAccount
An equity compensation account under a connection, holding awards such as restricted stock units, employee stock options or an employee stock purchase plan. Stock plan accounts do not place orders. `net_value` is real-time or cached depending on the caller's plan, and always cached on `AccountInformation_listAllUserAccounts`.  **Beta:** stock plan accounts are currently identified only for Fidelity and Schwab connections, and returned with this kind only for partners it has been enabled for - - please contact the SnapTrade team to enable it. Until then, these accounts are returned as `investment`. This schema may change. 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** | Discriminator for the account kind. | 
**Id** | **string** | Unique identifier for the connected institution account. This is the UUID used to reference the account in SnapTrade. | 
**ConnectionId** | **string** | Unique identifier for the connection (brokerage_authorization_id). This is the UUID used to reference the connection in SnapTrade. | 
**Status** | **ConnectionAccountStatus** |  | [optional] 
**DisplayName** | **string** | A display name for the account. Either assigned by the user or by the institution itself. | [optional] 
**MaskedAccountNumber** | **string** | The account number assigned by the institution, masked to the last 4 characters (e.g. &#x60;****4821&#x60;). Omitted when the institution does not provide an account number. | [optional] 
**InstitutionAccountId** | **string** | A stable and unique account identifier provided by the institution. Will be set to null if not provided. When present, can be used to check if a user has connected the same institution account across multiple connections. | [optional] 
**InstitutionId** | **string** | Unique identifier for the institution that holds the account. | [optional] 
**OpeningDate** | **DateTime?** | Timestamp in [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) format indicating when the account was opened at the institution. Only populated for institutions that expose this data; &#x60;null&#x60; for all other institutions. | [optional] 
**SyncStatus** | [**StockPlanAccountSyncStatus**](StockPlanAccountSyncStatus.md) |  | 
**RawType** | **string** | The account type as provided by the institution. | [optional] 
**PlanType** | **string** | The kind of award plan the account holds, normalized across institutions. Omitted when the institution reports every plan in one account. - &#x60;restricted_stock_unit&#x60;: Restricted stock units. - &#x60;employee_stock_option&#x60;: Employee stock options. - &#x60;stock_appreciation_right&#x60;: Stock appreciation rights. - &#x60;restricted_stock_award&#x60;: Restricted stock awards. - &#x60;performance_award&#x60;: Performance awards. - &#x60;espp&#x60;: An employee stock purchase plan. - &#x60;other&#x60;: Another kind of plan.  | [optional] 
**VestedValue** | [**StockPlanAccountVestedValue**](StockPlanAccountVestedValue.md) |  | [optional] 
**UnvestedValue** | [**StockPlanAccountUnvestedValue**](StockPlanAccountUnvestedValue.md) |  | [optional] 
**NetValue** | [**StockPlanAccountNetValue**](StockPlanAccountNetValue.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

