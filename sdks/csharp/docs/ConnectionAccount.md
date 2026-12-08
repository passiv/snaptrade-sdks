# SnapTrade.Net.Model.ConnectionAccount
A single account under a connection, from the `kind`-discriminated union used by `Connections_listConnectionAccounts` and `AccountInformation_listAllUserAccounts`. Use `kind` to determine which schema is present.  `investment`, `deposit`, `line_of_credit`, `annuity`, `mortgage`, and `stock_plan` are implemented today.  **Beta:** `stock_plan` is returned only for partners it has been enabled for - - please contact the SnapTrade team to enable it. Until then, stock plan accounts are returned as `investment`. 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Kind** | **string** | Discriminator for the account kind. | 
**Id** | **string** | Unique identifier for the connected institution account. This is the UUID used to reference the account in SnapTrade. | 
**ConnectionId** | **string** | Unique identifier for the connection (brokerage_authorization_id). This is the UUID used to reference the connection in SnapTrade. | 
**Status** | **ConnectionAccountStatus** |  | [optional] 
**DisplayName** | **string** | A display name for the account. Either assigned by the user or by the institution itself. | [optional] 
**MaskedAccountNumber** | **string** | The account number assigned by the institution, masked to the last 4 characters (e.g. &#x60;****4821&#x60;). Omitted when the institution does not provide an account number. | 
**InstitutionAccountId** | **string** | A stable and unique account identifier provided by the institution. Will be set to null if not provided. When present, can be used to check if a user has connected the same institution account across multiple connections. | [optional] 
**InstitutionId** | **string** | Unique identifier for the institution that holds the account. | [optional] 
**OpeningDate** | **DateTime?** | Timestamp in [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) format indicating when the account was opened at the institution. Only populated for institutions that expose this data; &#x60;null&#x60; for all other institutions. | [optional] 
**FundingDate** | **DateTime?** | Timestamp in [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) format indicating when the account was funded. Only populated for institutions that expose this data; &#x60;null&#x60; for all other institutions. See [supported institutions](https://support.snaptrade.com/brokerages) for the full list. | [optional] 
**SyncStatus** | [**StockPlanAccountSyncStatus**](StockPlanAccountSyncStatus.md) |  | 
**RawType** | **string** | The account type as provided by the institution. | [optional] 
**CashOrMargin** | **string** | Whether the account is a cash or margin account, normalized across institutions. - &#x60;cash&#x60;: The account cannot borrow on margin. Includes registered, retirement and employer plan accounts that can&#39;t use margin (for example TFSA, RRSP, 401(k) or ISA). - &#x60;margin&#x60;: A margin account, including portfolio margin accounts. Some institutions also report retirement accounts with limited margin (for example, trading before funds settle) as margin accounts. - &#x60;unknown&#x60;: SnapTrade doesn&#39;t have enough information to tell, or the distinction doesn&#39;t apply to the account (for example crypto accounts).  Coverage is limited for Fidelity because its API doesn&#39;t report it for every account; Fidelity accounts default to &#x60;unknown&#x60; where it can&#39;t be determined.  | [optional] 
**IsPaper** | **bool** | Indicates whether the account is a paper (simulated) trading account. | 
**NetValue** | [**StockPlanAccountNetValue**](StockPlanAccountNetValue.md) |  | [optional] 
**MinimumPaymentAmount** | [**LineOfCreditAccountMinimumPaymentAmount**](LineOfCreditAccountMinimumPaymentAmount.md) |  | [optional] 
**AvailableCredit** | [**LineOfCreditAccountAvailableCredit**](LineOfCreditAccountAvailableCredit.md) |  | [optional] 
**NextPaymentDate** | **DateTime?** | The date the account&#39;s next payment is due, in &#x60;YYYY-MM-DD&#x60; format. Omitted when no such data is available. | [optional] 
**PlanType** | **string** | The kind of award plan the account holds, normalized across institutions. Omitted when the institution reports every plan in one account. - &#x60;restricted_stock_unit&#x60;: Restricted stock units. - &#x60;employee_stock_option&#x60;: Employee stock options. - &#x60;stock_appreciation_right&#x60;: Stock appreciation rights. - &#x60;restricted_stock_award&#x60;: Restricted stock awards. - &#x60;performance_award&#x60;: Performance awards. - &#x60;espp&#x60;: An employee stock purchase plan. - &#x60;other&#x60;: Another kind of plan.  | [optional] 
**VestedValue** | [**StockPlanAccountVestedValue**](StockPlanAccountVestedValue.md) |  | [optional] 
**UnvestedValue** | [**StockPlanAccountUnvestedValue**](StockPlanAccountUnvestedValue.md) |  | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

