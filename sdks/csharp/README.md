# SnapTrade.Net - C#

[![NuGet](https://img.shields.io/badge/NuGet-6.1.10-blue.svg)](https://www.nuget.org/packages/SnapTrade.Net/6.1.10)
[![More Info](https://img.shields.io/badge/More%20Info-Click%20Here-orange)](https://snaptrade.com/)

Connect brokerage accounts to your app for live positions and trading.

## Rate limiting

Two limits apply to requests signed with your `clientId`. The stricter one
wins, and exceeding either returns `429 Too Many Requests`.

- **Customer-level** — 250 requests/minute by default, scoped to your
  `clientId` and applied across all endpoints. Reported in
  `X-RateLimit-Limit`, `X-RateLimit-Remaining` and `X-RateLimit-Reset`.
- **Account-level** — 10 requests/minute per account, scoped to
  (`clientId`, `accountId`). All covered operations for one account draw on
  the same bucket — reading balances and reading positions share it — and
  enforcement does not depend on the HTTP method, so updating an account
  consumes the same bucket as reading it. Only enforced for Personal users,
  and only for integrations it has been rolled out to — it is not yet in
  force for every Personal integration. It also does not apply on every
  operation that documents a 429 below. Where it applies it is reported in
  `X-RateLimit-Account-Limit`, `X-RateLimit-Account-Remaining` and
  `X-RateLimit-Account-Reset`. Do not read the absence of those headers as
  proof the limit is off — some configurations omit the rate limit headers
  while still enforcing the limit, so header absence tells you nothing
  about your allowance.

On a 429, `X-RateLimit-Remaining: 0` means you hit the customer-level limit
and `X-RateLimit-Account-Remaining: 0` means the account-level one. Wait for
the corresponding `*-Reset` value (seconds) before retrying, or fall back to
exponential backoff with jitter.

Not every 429 is explained by those headers. A separate
per-authenticated-user limit, reported in no `X-RateLimit-*` header, covers
OAuth-authenticated requests and signed requests in configurations where the
customer-level limit is not in effect — on the operations that use the
default throttles. A few operations override those and are governed by the
customer-level limit alone. The two do not stack: a signed request
governed by the customer-level limit above is not additionally subject to the
per-user one. If a 429 arrives with no header at zero — or with no
`X-RateLimit-*` headers at all — honour `Retry-After` and back off. Treat the
remaining counts as a hint, not a guarantee that the next request will
succeed.

Because the customer-level limit applies everywhere, any signed request can
return 429.

**OAuth-authenticated requests are an exception.** They are not subject to
the customer-level limit and do not receive `X-RateLimit-Limit`,
`X-RateLimit-Remaining` or `X-RateLimit-Reset` — do not wait on those headers
or design around a customer-level allowance on this path. The account-level
limit still applies to them on the account-data endpoints above, reported in
the `X-RateLimit-Account-*` headers. On operations using the default
throttles the per-user limit above applies to them as well, so an OAuth
request can be rejected while the account headers still show capacity; on
the few operations that override those throttles, OAuth callers have no
per-user ceiling at all. Drive retries from `Retry-After` and exponential
backoff with jitter rather than from the headers.

See https://docs.snaptrade.com/docs/ratelimiting.


## Frameworks supported
- .NET Core >=1.0
- .NET Framework >=4.6
- Mono/Xamarin >=vNext

## Installation

Using the [.NET Core command-line interface (CLI) tools][dotnet-core-cli-tools]:

```sh
dotnet add package SnapTrade.Net
```

Using the [NuGet Command Line Interface (CLI)][nuget-cli]:

```sh
nuget install SnapTrade.Net
```

Using the [Package Manager Console][package-manager-console]:

```powershell
Install-Package SnapTrade.Net
```

From within Visual Studio:

1. Open the Solution Explorer.
2. Right-click on a project within your solution.
3. Click on *Manage NuGet Packages...*
4. Click on the *Browse* tab and search for "SnapTrade.Net".
5. Click on the "SnapTrade.Net" package, select the appropriate version in the
   right-tab and click *Install*.

## Getting Started

```csharp
using System;
using System.Collections.Generic;
using System.Diagnostics;
using SnapTrade.Net.Client;
using SnapTrade.Net.Model;

namespace Example
{
    public class GetAccountActivitiesExample
    {
        public static void Main()
        {
            Snaptrade client = new Snaptrade();
            // Configure custom BasePath if desired
            // client.SetBasePath("https://api.snaptrade.com/api/v1");
            client.SetClientId(System.Environment.GetEnvironmentVariable("SNAPTRADE_CLIENT_ID"));
            client.SetConsumerKey(System.Environment.GetEnvironmentVariable("SNAPTRADE_CONSUMER_KEY"));

            var accountId = "917c8734-8470-4a3e-a18f-57c3f2ee6631";
            var userId = "snaptrade-user-123";
            var userSecret = "adf2aa34-8219-40f7-a6b3-60156985cc61";
            var startDate = DateTime.Parse("2022-01-24"); // The start date (inclusive) of the transaction history to retrieve. If not provided, the default is the first transaction known to SnapTrade based on `trade_date`. (optional) 
            var endDate = DateTime.Parse("2022-01-24"); // The end date (inclusive) of the transaction history to retrieve. If not provided, the default is the last transaction known to SnapTrade based on `trade_date`. (optional) 
            var offset = 56; // An integer that specifies the starting point of the paginated results. Default is 0. (optional) 
            var limit = 56; // An integer that specifies the maximum number of transactions to return. Default of 1000. (optional) 
            var type = "BUY,SELL,DIVIDEND"; // Optional comma separated list of transaction types to filter by. SnapTrade does a best effort to categorize brokerage transaction types into a common set of values. Here are some of the most popular values:   - `BUY` - Asset bought.   - `SELL` - Asset sold.   - `DIVIDEND` - Dividend payout.   - `SUBSTITUTE_DIVIDEND` - Payment in lieu of a dividend.   - `CAPITAL_GAINS_LONG` - Long-term capital-gain distribution.   - `CAPITAL_GAINS_SHORT` - Short-term capital-gain distribution.   - `CONTRIBUTION` - Cash contribution.   - `WITHDRAWAL` - Cash withdrawal.   - `REI` - Dividend reinvestment.   - `STOCK_DIVIDEND` - A type of dividend where a company distributes shares instead of cash   - `INTEREST` - Interest deposited into the account.   - `FEE` - Fee withdrawn from the account.   - `TAX` - A tax related fee.   - `OPTIONEXPIRATION` - Option expiration event.   - `OPTIONASSIGNMENT` - Option assignment event.   - `OPTIONEXERCISE` - Option exercise event.   - `TRANSFER` - Transfer of assets from one account to another.   - `SPLIT` - A stock share split.  (optional) 
            
            try
            {
                // List account activities
                PaginatedUniversalActivity result = client.AccountInformation.GetAccountActivities(accountId, userId, userSecret, startDate, endDate, offset, limit, type);
                Console.WriteLine(result);
            }
            catch (ApiException e)
            {
                Console.WriteLine("Exception when calling AccountInformationApi.GetAccountActivities: " + e.Message);
                Console.WriteLine("Status Code: "+ e.ErrorCode);
                Console.WriteLine(e.StackTrace);
            }
            catch (ClientException e)
            {
                Console.WriteLine(e.Response.StatusCode);
                Console.WriteLine(e.Response.RawContent);
                Console.WriteLine(e.InnerException);
            }
        }
    }
}
```

## Documentation for API Endpoints

All URIs are relative to *https://api.snaptrade.com*

Class | Method | HTTP request | Description
------------ | ------------- | ------------- | -------------
*AccountInformationApi* | [**GetAccountActivities**](docs/AccountInformationApi.md#getaccountactivities) | **GET** /accounts/{accountId}/activities | List account activities
*AccountInformationApi* | [**GetAccountBalanceHistory**](docs/AccountInformationApi.md#getaccountbalancehistory) | **GET** /accounts/{accountId}/balanceHistory | List historical account total value
*AccountInformationApi* | [**GetAccountBalancesV2**](docs/AccountInformationApi.md#getaccountbalancesv2) | **GET** /accounts/{accountId}/balances/v2 | List account balances
*AccountInformationApi* | [**GetAccountDetails**](docs/AccountInformationApi.md#getaccountdetails) | **GET** /accounts/{accountId}/details | Get account details
*AccountInformationApi* | [**GetAccountOrder**](docs/AccountInformationApi.md#getaccountorder) | **GET** /accounts/{accountId}/orders/{brokerageOrderId} | Get account order detail
*AccountInformationApi* | [**GetAccountTransactions**](docs/AccountInformationApi.md#getaccounttransactions) | **GET** /accounts/{accountId}/transactions | List account transactions
*AccountInformationApi* | [**GetAllAccountOrders**](docs/AccountInformationApi.md#getallaccountorders) | **GET** /accounts/{accountId}/orders/all | List all account orders
*AccountInformationApi* | [**GetAllAccountPositions**](docs/AccountInformationApi.md#getallaccountpositions) | **GET** /accounts/{accountId}/positions/all | List all account positions
*AccountInformationApi* | [**GetAllAccountRecentOrders**](docs/AccountInformationApi.md#getallaccountrecentorders) | **GET** /accounts/{accountId}/orders/recent | List all account recent orders (last 24 hours only)
*AccountInformationApi* | [**GetUserAccountBalance**](docs/AccountInformationApi.md#getuseraccountbalance) | **GET** /accounts/{accountId}/balances | List account balances (deprecated)
*AccountInformationApi* | [**GetUserAccountDetails**](docs/AccountInformationApi.md#getuseraccountdetails) | **GET** /accounts/{accountId} | Get account detail
*AccountInformationApi* | [**GetUserAccountOrderDetail**](docs/AccountInformationApi.md#getuseraccountorderdetail) | **POST** /accounts/{accountId}/orders/details | Get account order detail
*AccountInformationApi* | [**GetUserAccountOrders**](docs/AccountInformationApi.md#getuseraccountorders) | **GET** /accounts/{accountId}/orders | List account orders
*AccountInformationApi* | [**GetUserAccountRecentOrders**](docs/AccountInformationApi.md#getuseraccountrecentorders) | **GET** /accounts/{accountId}/recentOrders | List account recent orders (last 24 hours only)
*AccountInformationApi* | [**GetUserAccountReturnRates**](docs/AccountInformationApi.md#getuseraccountreturnrates) | **GET** /accounts/{accountId}/returnRates | List account rate of returns
*AccountInformationApi* | [**GetUserHoldings**](docs/AccountInformationApi.md#getuserholdings) | **GET** /accounts/{accountId}/holdings | List account holdings
*AccountInformationApi* | [**ListAllUserAccounts**](docs/AccountInformationApi.md#listalluseraccounts) | **GET** /accounts/all | List all user accounts
*AccountInformationApi* | [**ListUserAccounts**](docs/AccountInformationApi.md#listuseraccounts) | **GET** /accounts | List user accounts
*AccountInformationApi* | [**UpdateUserAccount**](docs/AccountInformationApi.md#updateuseraccount) | **PUT** /accounts/{accountId} | Update details of an investment account
*APIStatusApi* | [**Check**](docs/APIStatusApi.md#check) | **GET** / | Get API Status
*AuthenticationApi* | [**DeleteSnapTradeUser**](docs/AuthenticationApi.md#deletesnaptradeuser) | **DELETE** /snapTrade/deleteUser | Delete user
*AuthenticationApi* | [**ListSnapTradeUsers**](docs/AuthenticationApi.md#listsnaptradeusers) | **GET** /snapTrade/listUsers | List all users
*AuthenticationApi* | [**LoginSnapTradeUser**](docs/AuthenticationApi.md#loginsnaptradeuser) | **POST** /snapTrade/login | Generate Connection Portal URL
*AuthenticationApi* | [**RegisterSnapTradeUser**](docs/AuthenticationApi.md#registersnaptradeuser) | **POST** /snapTrade/registerUser | Register user
*AuthenticationApi* | [**ResetSnapTradeUserSecret**](docs/AuthenticationApi.md#resetsnaptradeusersecret) | **POST** /snapTrade/resetUserSecret | Rotate user secret
*ConnectionsApi* | [**DeleteConnection**](docs/ConnectionsApi.md#deleteconnection) | **DELETE** /connection/{connectionId} | Delete connection
*ConnectionsApi* | [**DetailBrokerageAuthorization**](docs/ConnectionsApi.md#detailbrokerageauthorization) | **GET** /authorizations/{authorizationId} | Get connection detail
*ConnectionsApi* | [**DisableBrokerageAuthorization**](docs/ConnectionsApi.md#disablebrokerageauthorization) | **POST** /authorizations/{authorizationId}/disable | Force disable connection
*ConnectionsApi* | [**ListBrokerageAuthorizationAccounts**](docs/ConnectionsApi.md#listbrokerageauthorizationaccounts) | **GET** /authorizations/{authorizationId}/accounts | List accounts for a connection
*ConnectionsApi* | [**ListBrokerageAuthorizations**](docs/ConnectionsApi.md#listbrokerageauthorizations) | **GET** /authorizations | List all connections
*ConnectionsApi* | [**ListConnectionAccounts**](docs/ConnectionsApi.md#listconnectionaccounts) | **GET** /connections/{connectionId}/accounts | List accounts
*ConnectionsApi* | [**RefreshBrokerageAuthorization**](docs/ConnectionsApi.md#refreshbrokerageauthorization) | **POST** /authorizations/{authorizationId}/refresh | Refresh holdings for a connection
*ConnectionsApi* | [**ReturnRates**](docs/ConnectionsApi.md#returnrates) | **GET** /authorizations/{authorizationId}/returnRates | List connection rate of returns
*ConnectionsApi* | [**SyncBrokerageAuthorizationTransactions**](docs/ConnectionsApi.md#syncbrokerageauthorizationtransactions) | **POST** /authorizations/{authorizationId}/transactions/sync | Sync transactions for a connection
*ExperimentalEndpointsApi* | [**AddSubscription**](docs/ExperimentalEndpointsApi.md#addsubscription) | **POST** /snapTrade/tradeDetection/subscriptions | Add a Trade Detection subscription
*ExperimentalEndpointsApi* | [**CancelSubscription**](docs/ExperimentalEndpointsApi.md#cancelsubscription) | **POST** /snapTrade/tradeDetection/subscriptions/cancel | Cancel a Trade Detection subscription
*ExperimentalEndpointsApi* | [**GetUserAccountOrderDetailV2**](docs/ExperimentalEndpointsApi.md#getuseraccountorderdetailv2) | **GET** /accounts/{accountId}/orders/details/v2/{brokerageOrderId} | Get account order detail (V2)
*ExperimentalEndpointsApi* | [**GetUserAccountOrdersV2**](docs/ExperimentalEndpointsApi.md#getuseraccountordersv2) | **GET** /accounts/{accountId}/orders/v2 | List account orders v2
*ExperimentalEndpointsApi* | [**GetUserAccountRecentOrdersV2**](docs/ExperimentalEndpointsApi.md#getuseraccountrecentordersv2) | **GET** /accounts/{accountId}/recentOrders/v2 | List account recent orders (V2, last 24 hours only)
*ExperimentalEndpointsApi* | [**ListSubscriptions**](docs/ExperimentalEndpointsApi.md#listsubscriptions) | **GET** /snapTrade/tradeDetection/subscriptions | List active Trade Detection subscriptions
*ManagementApi* | [**GetStats**](docs/ManagementApi.md#getstats) | **GET** /management/stats | Get usage stats
*ManagementApi* | [**GetStatsLegacy**](docs/ManagementApi.md#getstatslegacy) | **GET** /snapTrade/stats | Get usage stats (deprecated)
*ReferenceDataApi* | [**GetPartnerInfo**](docs/ReferenceDataApi.md#getpartnerinfo) | **GET** /snapTrade/partners | Get Client Info
*ReferenceDataApi* | [**GetStockExchanges**](docs/ReferenceDataApi.md#getstockexchanges) | **GET** /exchanges | Get exchanges
*ReferenceDataApi* | [**GetSymbols**](docs/ReferenceDataApi.md#getsymbols) | **POST** /symbols | Search symbols
*ReferenceDataApi* | [**GetSymbolsByTicker**](docs/ReferenceDataApi.md#getsymbolsbyticker) | **GET** /symbols/{query} | Get symbol detail
*ReferenceDataApi* | [**ListAllBrokerageAuthorizationType**](docs/ReferenceDataApi.md#listallbrokerageauthorizationtype) | **GET** /brokerageAuthorizationTypes | Get all brokerage authorization types
*ReferenceDataApi* | [**ListAllBrokerageInstruments**](docs/ReferenceDataApi.md#listallbrokerageinstruments) | **GET** /brokerages/{slug}/instruments | Get brokerage instruments
*ReferenceDataApi* | [**ListAllBrokerages**](docs/ReferenceDataApi.md#listallbrokerages) | **GET** /brokerages | Get brokerages
*ReferenceDataApi* | [**ListInstitutionInstruments**](docs/ReferenceDataApi.md#listinstitutioninstruments) | **GET** /institutions/{slug}/instruments | List institution instruments
*ReferenceDataApi* | [**ListInstitutions**](docs/ReferenceDataApi.md#listinstitutions) | **GET** /institutions | List institutions
*ReferenceDataApi* | [**SymbolSearchUserAccount**](docs/ReferenceDataApi.md#symbolsearchuseraccount) | **POST** /accounts/{accountId}/symbols | Search account symbols
*TradingApi* | [**CancelOrder**](docs/TradingApi.md#cancelorder) | **POST** /accounts/{accountId}/trading/cancel | Cancel order
*TradingApi* | [**GetCryptocurrencyPairQuote**](docs/TradingApi.md#getcryptocurrencypairquote) | **GET** /accounts/{accountId}/trading/instruments/cryptocurrencyPairs/{instrumentSymbol}/quote | Get crypto pair quote
*TradingApi* | [**GetOptionImpact**](docs/TradingApi.md#getoptionimpact) | **POST** /accounts/{accountId}/trading/options/impact | Get option order impact
*TradingApi* | [**GetOrderImpact**](docs/TradingApi.md#getorderimpact) | **POST** /trade/impact | Check equity order impact
*TradingApi* | [**GetUserAccountOptionQuotes**](docs/TradingApi.md#getuseraccountoptionquotes) | **GET** /accounts/{accountId}/quotes/options | Get option quote
*TradingApi* | [**GetUserAccountQuotes**](docs/TradingApi.md#getuseraccountquotes) | **GET** /accounts/{accountId}/quotes | Get equity symbol quotes
*TradingApi* | [**PlaceComplexOrder**](docs/TradingApi.md#placecomplexorder) | **POST** /accounts/{accountId}/trading/complex | Place complex order
*TradingApi* | [**PlaceCryptoOrder**](docs/TradingApi.md#placecryptoorder) | **POST** /accounts/{accountId}/trading/crypto | Place crypto order
*TradingApi* | [**PlaceForceOrder**](docs/TradingApi.md#placeforceorder) | **POST** /trade/place | Place equity order
*TradingApi* | [**PlaceMlegOrder**](docs/TradingApi.md#placemlegorder) | **POST** /accounts/{accountId}/trading/options | Place option order
*TradingApi* | [**PlaceOrder**](docs/TradingApi.md#placeorder) | **POST** /trade/{tradeId} | Place checked equity order
*TradingApi* | [**PlaceSimpleOrder**](docs/TradingApi.md#placesimpleorder) | **POST** /accounts/{accountId}/trading/simple | Place a simple order (beta)
*TradingApi* | [**PreviewCryptoOrder**](docs/TradingApi.md#previewcryptoorder) | **POST** /accounts/{accountId}/trading/crypto/preview | Preview crypto order
*TradingApi* | [**ReplaceOrder**](docs/TradingApi.md#replaceorder) | **POST** /accounts/{accountId}/trading/replace | Replace order
*TradingApi* | [**SearchCryptocurrencyPairInstruments**](docs/TradingApi.md#searchcryptocurrencypairinstruments) | **GET** /accounts/{accountId}/trading/instruments/cryptocurrencyPairs | Get crypto pairs


## Documentation for Models

 - [Account](docs/Account.md)
 - [AccountBalance](docs/AccountBalance.md)
 - [AccountBalanceTotal](docs/AccountBalanceTotal.md)
 - [AccountBalancesV2Response](docs/AccountBalancesV2Response.md)
 - [AccountBalancesV2ResponseBuyingPowerInner](docs/AccountBalancesV2ResponseBuyingPowerInner.md)
 - [AccountBalancesV2ResponseDataFreshness](docs/AccountBalancesV2ResponseDataFreshness.md)
 - [AccountBalancesV2ResponseMargin](docs/AccountBalancesV2ResponseMargin.md)
 - [AccountBalancesV2ResponseNetValue](docs/AccountBalancesV2ResponseNetValue.md)
 - [AccountHoldings](docs/AccountHoldings.md)
 - [AccountHoldingsAccount](docs/AccountHoldingsAccount.md)
 - [AccountInformationGetUserAccountOrderDetailRequest](docs/AccountInformationGetUserAccountOrderDetailRequest.md)
 - [AccountInformationGetUserHoldings409Response](docs/AccountInformationGetUserHoldings409Response.md)
 - [AccountOrder](docs/AccountOrder.md)
 - [AccountOrderGroup](docs/AccountOrderGroup.md)
 - [AccountOrderGroupNullable](docs/AccountOrderGroupNullable.md)
 - [AccountOrderLeg](docs/AccountOrderLeg.md)
 - [AccountOrderPriceEffect](docs/AccountOrderPriceEffect.md)
 - [AccountOrderPriceEffectNullable](docs/AccountOrderPriceEffectNullable.md)
 - [AccountOrderRecord](docs/AccountOrderRecord.md)
 - [AccountOrderRecordLeg](docs/AccountOrderRecordLeg.md)
 - [AccountOrderRecordLegInstrument](docs/AccountOrderRecordLegInstrument.md)
 - [AccountOrderRecordNullable](docs/AccountOrderRecordNullable.md)
 - [AccountOrderRecordStatus](docs/AccountOrderRecordStatus.md)
 - [AccountOrderRecordStatusV2](docs/AccountOrderRecordStatusV2.md)
 - [AccountOrderRecordStatusV2Nullable](docs/AccountOrderRecordStatusV2Nullable.md)
 - [AccountOrderRecordV2](docs/AccountOrderRecordV2.md)
 - [AccountOrderRecordV2OrderRole](docs/AccountOrderRecordV2OrderRole.md)
 - [AccountOrderRecordV2OrderRoleNullable](docs/AccountOrderRecordV2OrderRoleNullable.md)
 - [AccountOrdersV2Response](docs/AccountOrdersV2Response.md)
 - [AccountPosition](docs/AccountPosition.md)
 - [AccountSimple](docs/AccountSimple.md)
 - [AccountSyncStatus](docs/AccountSyncStatus.md)
 - [AccountTransactionsResponse](docs/AccountTransactionsResponse.md)
 - [AccountTransactionsResponsePagination](docs/AccountTransactionsResponsePagination.md)
 - [AccountUniversalActivity](docs/AccountUniversalActivity.md)
 - [AccountValueHistoryItem](docs/AccountValueHistoryItem.md)
 - [AccountValueHistoryResponse](docs/AccountValueHistoryResponse.md)
 - [ActionStrict](docs/ActionStrict.md)
 - [ActionStrictWithOptions](docs/ActionStrictWithOptions.md)
 - [Activity](docs/Activity.md)
 - [AdrInstrument](docs/AdrInstrument.md)
 - [AllAccountOrdersResponse](docs/AllAccountOrdersResponse.md)
 - [AllAccountOrdersResponseDataFreshness](docs/AllAccountOrdersResponseDataFreshness.md)
 - [AllAccountPositionsResponse](docs/AllAccountPositionsResponse.md)
 - [AllAccountPositionsResponseDataFreshness](docs/AllAccountPositionsResponseDataFreshness.md)
 - [AllUserAccountsResponse](docs/AllUserAccountsResponse.md)
 - [AnnuityAccount](docs/AnnuityAccount.md)
 - [AnnuityAccountNetValue](docs/AnnuityAccountNetValue.md)
 - [AnnuityAccountSyncStatus](docs/AnnuityAccountSyncStatus.md)
 - [AuthenticationLoginSnapTradeUser200Response](docs/AuthenticationLoginSnapTradeUser200Response.md)
 - [Balance](docs/Balance.md)
 - [BalanceCurrency](docs/BalanceCurrency.md)
 - [BalanceV2CurrencyAmount](docs/BalanceV2CurrencyAmount.md)
 - [BalanceV2Money](docs/BalanceV2Money.md)
 - [Brokerage](docs/Brokerage.md)
 - [BrokerageAuthorization](docs/BrokerageAuthorization.md)
 - [BrokerageAuthorizationDataFreshnessMode](docs/BrokerageAuthorizationDataFreshnessMode.md)
 - [BrokerageAuthorizationDisabledConfirmation](docs/BrokerageAuthorizationDisabledConfirmation.md)
 - [BrokerageAuthorizationRefreshConfirmation](docs/BrokerageAuthorizationRefreshConfirmation.md)
 - [BrokerageAuthorizationTransactionsSyncConfirmation](docs/BrokerageAuthorizationTransactionsSyncConfirmation.md)
 - [BrokerageAuthorizationTypeReadOnly](docs/BrokerageAuthorizationTypeReadOnly.md)
 - [BrokerageAuthorizationTypeReadOnlyBrokerage](docs/BrokerageAuthorizationTypeReadOnlyBrokerage.md)
 - [BrokerageInstrument](docs/BrokerageInstrument.md)
 - [BrokerageInstrumentsResponse](docs/BrokerageInstrumentsResponse.md)
 - [BrokerageType](docs/BrokerageType.md)
 - [CancelOrderResponse](docs/CancelOrderResponse.md)
 - [CashInstrument](docs/CashInstrument.md)
 - [CefInstrument](docs/CefInstrument.md)
 - [CfdInstrument](docs/CfdInstrument.md)
 - [ChildBrokerageOrderIDs](docs/ChildBrokerageOrderIDs.md)
 - [ChildBrokerageOrderIDsNullable](docs/ChildBrokerageOrderIDsNullable.md)
 - [ComplexOrderLeg](docs/ComplexOrderLeg.md)
 - [ComplexOrderResponse](docs/ComplexOrderResponse.md)
 - [ConnectedAssetPartnerStats](docs/ConnectedAssetPartnerStats.md)
 - [ConnectionAccount](docs/ConnectionAccount.md)
 - [ConnectionAccountStatus](docs/ConnectionAccountStatus.md)
 - [ConnectionAccountSyncStatus](docs/ConnectionAccountSyncStatus.md)
 - [ConnectionAccountsResponse](docs/ConnectionAccountsResponse.md)
 - [CryptoInstrument](docs/CryptoInstrument.md)
 - [CryptoOrderForm](docs/CryptoOrderForm.md)
 - [CryptoOrderPreview](docs/CryptoOrderPreview.md)
 - [CryptoOrderPreviewEstimatedFee](docs/CryptoOrderPreviewEstimatedFee.md)
 - [CryptoTradingInstrument](docs/CryptoTradingInstrument.md)
 - [CryptocurrencyPair](docs/CryptocurrencyPair.md)
 - [CryptocurrencyPairQuote](docs/CryptocurrencyPairQuote.md)
 - [Currency](docs/Currency.md)
 - [CurrencyNullable](docs/CurrencyNullable.md)
 - [DeleteConnectionConfirmation](docs/DeleteConnectionConfirmation.md)
 - [DeleteUserResponse](docs/DeleteUserResponse.md)
 - [DepositAccount](docs/DepositAccount.md)
 - [DepositAccountNetValue](docs/DepositAccountNetValue.md)
 - [DepositAccountSyncStatus](docs/DepositAccountSyncStatus.md)
 - [DividendAtDate](docs/DividendAtDate.md)
 - [EmployeeStockOptionInstrument](docs/EmployeeStockOptionInstrument.md)
 - [EncryptedResponse](docs/EncryptedResponse.md)
 - [EncryptedResponseEncryptedMessageData](docs/EncryptedResponseEncryptedMessageData.md)
 - [EquityAwardInstrument](docs/EquityAwardInstrument.md)
 - [EtfInstrument](docs/EtfInstrument.md)
 - [Exchange](docs/Exchange.md)
 - [ExchangeRatePairs](docs/ExchangeRatePairs.md)
 - [FigiInstrument](docs/FigiInstrument.md)
 - [FigiInstrumentNullable](docs/FigiInstrumentNullable.md)
 - [FutureInstrument](docs/FutureInstrument.md)
 - [FutureOptionInstrument](docs/FutureOptionInstrument.md)
 - [HoldingsStatus](docs/HoldingsStatus.md)
 - [IndexInstrument](docs/IndexInstrument.md)
 - [Institution](docs/Institution.md)
 - [InstitutionConnection](docs/InstitutionConnection.md)
 - [InstitutionConnectionNullable](docs/InstitutionConnectionNullable.md)
 - [InstitutionInstrument](docs/InstitutionInstrument.md)
 - [Instrument](docs/Instrument.md)
 - [InstrumentNullable](docs/InstrumentNullable.md)
 - [InstrumentTrading](docs/InstrumentTrading.md)
 - [InstrumentTradingSession](docs/InstrumentTradingSession.md)
 - [InstrumentTradingStatus](docs/InstrumentTradingStatus.md)
 - [InvestmentAccount](docs/InvestmentAccount.md)
 - [InvestmentAccountNetValue](docs/InvestmentAccountNetValue.md)
 - [LimitOrderType](docs/LimitOrderType.md)
 - [LineOfCreditAccount](docs/LineOfCreditAccount.md)
 - [LineOfCreditAccountAvailableCredit](docs/LineOfCreditAccountAvailableCredit.md)
 - [LineOfCreditAccountMinimumPaymentAmount](docs/LineOfCreditAccountMinimumPaymentAmount.md)
 - [LineOfCreditAccountNetValue](docs/LineOfCreditAccountNetValue.md)
 - [LineOfCreditAccountSyncStatus](docs/LineOfCreditAccountSyncStatus.md)
 - [LoginRedirectURI](docs/LoginRedirectURI.md)
 - [ManualTrade](docs/ManualTrade.md)
 - [ManualTradeAndImpact](docs/ManualTradeAndImpact.md)
 - [ManualTradeBalance](docs/ManualTradeBalance.md)
 - [ManualTradeForm](docs/ManualTradeForm.md)
 - [ManualTradeFormBracket](docs/ManualTradeFormBracket.md)
 - [ManualTradeFormComplex](docs/ManualTradeFormComplex.md)
 - [ManualTradeFormWithOptions](docs/ManualTradeFormWithOptions.md)
 - [ManualTradeImpact](docs/ManualTradeImpact.md)
 - [ManualTradePlaceTimeInForceStrict](docs/ManualTradePlaceTimeInForceStrict.md)
 - [ManualTradeReplaceForm](docs/ManualTradeReplaceForm.md)
 - [ManualTradeSymbol](docs/ManualTradeSymbol.md)
 - [MarketOrderType](docs/MarketOrderType.md)
 - [MlegActionStrict](docs/MlegActionStrict.md)
 - [MlegInstrumentType](docs/MlegInstrumentType.md)
 - [MlegLeg](docs/MlegLeg.md)
 - [MlegOrderResponse](docs/MlegOrderResponse.md)
 - [MlegOrderTypeStrict](docs/MlegOrderTypeStrict.md)
 - [MlegPriceEffectStrict](docs/MlegPriceEffectStrict.md)
 - [MlegPriceEffectStrictNullable](docs/MlegPriceEffectStrictNullable.md)
 - [MlegTradeForm](docs/MlegTradeForm.md)
 - [MlegTradingInstrument](docs/MlegTradingInstrument.md)
 - [Model400FailedRequestResponse](docs/Model400FailedRequestResponse.md)
 - [Model401FailedRequestResponse](docs/Model401FailedRequestResponse.md)
 - [Model402BrokerageAuthAlreadyDisabledException](docs/Model402BrokerageAuthAlreadyDisabledException.md)
 - [Model402BrokerageAuthDisabledResponse](docs/Model402BrokerageAuthDisabledResponse.md)
 - [Model403FailedRequestResponse](docs/Model403FailedRequestResponse.md)
 - [Model403FeatureNotEnabledResponse](docs/Model403FeatureNotEnabledResponse.md)
 - [Model404AccountUnavailableResponse](docs/Model404AccountUnavailableResponse.md)
 - [Model404FailedRequestResponse](docs/Model404FailedRequestResponse.md)
 - [Model425FailedRequestResponse](docs/Model425FailedRequestResponse.md)
 - [Model429TooManyRequestsResponse](docs/Model429TooManyRequestsResponse.md)
 - [Model500UnexpectedExceptionResponse](docs/Model500UnexpectedExceptionResponse.md)
 - [Model501NotImplementedResponse](docs/Model501NotImplementedResponse.md)
 - [Model503BrokerageRequestResponse](docs/Model503BrokerageRequestResponse.md)
 - [Model503CurrencyConversionUnavailableResponse](docs/Model503CurrencyConversionUnavailableResponse.md)
 - [MonthlyDividends](docs/MonthlyDividends.md)
 - [MortgageAccount](docs/MortgageAccount.md)
 - [MortgageAccountNetValue](docs/MortgageAccountNetValue.md)
 - [MortgageAccountSyncStatus](docs/MortgageAccountSyncStatus.md)
 - [MutualFundInstrument](docs/MutualFundInstrument.md)
 - [NetContributions](docs/NetContributions.md)
 - [NetDividend](docs/NetDividend.md)
 - [NotionalValue](docs/NotionalValue.md)
 - [NotionalValueNullable](docs/NotionalValueNullable.md)
 - [OAuthWebhookBase](docs/OAuthWebhookBase.md)
 - [OptionBrokerageSymbol](docs/OptionBrokerageSymbol.md)
 - [OptionChainInner](docs/OptionChainInner.md)
 - [OptionChainInnerChainPerRootInner](docs/OptionChainInnerChainPerRootInner.md)
 - [OptionChainInnerChainPerRootInnerChainPerStrikePriceInner](docs/OptionChainInnerChainPerRootInnerChainPerStrikePriceInner.md)
 - [OptionImpact](docs/OptionImpact.md)
 - [OptionInstrument](docs/OptionInstrument.md)
 - [OptionLeg](docs/OptionLeg.md)
 - [OptionQuote](docs/OptionQuote.md)
 - [OptionQuoteGreeks](docs/OptionQuoteGreeks.md)
 - [OptionStrategy](docs/OptionStrategy.md)
 - [OptionStrategyLegsInner](docs/OptionStrategyLegsInner.md)
 - [OptionsPosition](docs/OptionsPosition.md)
 - [OptionsSymbol](docs/OptionsSymbol.md)
 - [OptionsSymbolNullable](docs/OptionsSymbolNullable.md)
 - [OrderTypeConfiguration](docs/OrderTypeConfiguration.md)
 - [OrderTypeStrict](docs/OrderTypeStrict.md)
 - [OrderUpdatedResponse](docs/OrderUpdatedResponse.md)
 - [OtherInstrument](docs/OtherInstrument.md)
 - [OtherOrderType](docs/OtherOrderType.md)
 - [PaginatedInstitutionInstruments](docs/PaginatedInstitutionInstruments.md)
 - [PaginatedUniversalActivity](docs/PaginatedUniversalActivity.md)
 - [PaginationDetails](docs/PaginationDetails.md)
 - [PartnerData](docs/PartnerData.md)
 - [PartnerStats](docs/PartnerStats.md)
 - [PastValue](docs/PastValue.md)
 - [PerformanceAwardInstrument](docs/PerformanceAwardInstrument.md)
 - [PerformanceCustom](docs/PerformanceCustom.md)
 - [Position](docs/Position.md)
 - [PositionCurrency](docs/PositionCurrency.md)
 - [PositionSymbol](docs/PositionSymbol.md)
 - [PreferredStockInstrument](docs/PreferredStockInstrument.md)
 - [PricedInInstrument](docs/PricedInInstrument.md)
 - [PricedInInstrumentNullable](docs/PricedInInstrumentNullable.md)
 - [RateOfReturnObject](docs/RateOfReturnObject.md)
 - [RateOfReturnResponse](docs/RateOfReturnResponse.md)
 - [RecentOrdersResponse](docs/RecentOrdersResponse.md)
 - [RestrictedStockAwardInstrument](docs/RestrictedStockAwardInstrument.md)
 - [RestrictedStockUnitInstrument](docs/RestrictedStockUnitInstrument.md)
 - [SecurityType](docs/SecurityType.md)
 - [SessionEvent](docs/SessionEvent.md)
 - [SimpleOrderForm](docs/SimpleOrderForm.md)
 - [SimpleTradeForm](docs/SimpleTradeForm.md)
 - [SimpleTradeInstrument](docs/SimpleTradeInstrument.md)
 - [SimpleTradeLeg](docs/SimpleTradeLeg.md)
 - [SimpleTradeResponse](docs/SimpleTradeResponse.md)
 - [SimpleTradeResponseOrder](docs/SimpleTradeResponseOrder.md)
 - [SnapTradeHoldingsAccount](docs/SnapTradeHoldingsAccount.md)
 - [SnapTradeHoldingsTotalValue](docs/SnapTradeHoldingsTotalValue.md)
 - [SnapTradeLoginUserRequestBody](docs/SnapTradeLoginUserRequestBody.md)
 - [SnapTradeRegisterUserRequestBody](docs/SnapTradeRegisterUserRequestBody.md)
 - [Status](docs/Status.md)
 - [StockAppreciationRightInstrument](docs/StockAppreciationRightInstrument.md)
 - [StockInstrument](docs/StockInstrument.md)
 - [StockPlanAccount](docs/StockPlanAccount.md)
 - [StockPlanAccountNetValue](docs/StockPlanAccountNetValue.md)
 - [StockPlanAccountSyncStatus](docs/StockPlanAccountSyncStatus.md)
 - [StockPlanAccountUnvestedValue](docs/StockPlanAccountUnvestedValue.md)
 - [StockPlanAccountVestedValue](docs/StockPlanAccountVestedValue.md)
 - [StopLimitOrderType](docs/StopLimitOrderType.md)
 - [StopLoss](docs/StopLoss.md)
 - [StopOrderType](docs/StopOrderType.md)
 - [StrategyOrderRecord](docs/StrategyOrderRecord.md)
 - [StrategyQuotes](docs/StrategyQuotes.md)
 - [StrategyQuotesGreek](docs/StrategyQuotesGreek.md)
 - [SubPeriodReturnRate](docs/SubPeriodReturnRate.md)
 - [Symbol](docs/Symbol.md)
 - [SymbolCurrency](docs/SymbolCurrency.md)
 - [SymbolExchange](docs/SymbolExchange.md)
 - [SymbolNullable](docs/SymbolNullable.md)
 - [SymbolQuery](docs/SymbolQuery.md)
 - [SymbolsQuotesInner](docs/SymbolsQuotesInner.md)
 - [TakeProfit](docs/TakeProfit.md)
 - [TaxLot](docs/TaxLot.md)
 - [TimeInForceStrict](docs/TimeInForceStrict.md)
 - [TokenizedAssetInstrument](docs/TokenizedAssetInstrument.md)
 - [TradeDetectionAddSubscriptionRequest](docs/TradeDetectionAddSubscriptionRequest.md)
 - [TradeDetectionCancelSubscriptionRequest](docs/TradeDetectionCancelSubscriptionRequest.md)
 - [TradeDetectionCancelSubscriptionResponse](docs/TradeDetectionCancelSubscriptionResponse.md)
 - [TradeDetectionSubscription](docs/TradeDetectionSubscription.md)
 - [TradingGetUserAccountOptionQuotes410Response](docs/TradingGetUserAccountOptionQuotes410Response.md)
 - [TradingInstrument](docs/TradingInstrument.md)
 - [TradingPlaceMlegOrder409Response](docs/TradingPlaceMlegOrder409Response.md)
 - [TradingPlaceSimpleOrder409Response](docs/TradingPlaceSimpleOrder409Response.md)
 - [TradingSearchCryptocurrencyPairInstruments200Response](docs/TradingSearchCryptocurrencyPairInstruments200Response.md)
 - [TradingSession](docs/TradingSession.md)
 - [TrailingStop](docs/TrailingStop.md)
 - [TrailingStopLimitOrderType](docs/TrailingStopLimitOrderType.md)
 - [TrailingStopNullable](docs/TrailingStopNullable.md)
 - [TrailingStopOrderType](docs/TrailingStopOrderType.md)
 - [TransactionsStatus](docs/TransactionsStatus.md)
 - [USExchange](docs/USExchange.md)
 - [UnderlyingCfdInstrument](docs/UnderlyingCfdInstrument.md)
 - [UnderlyingOptionInstrument](docs/UnderlyingOptionInstrument.md)
 - [UnderlyingSymbol](docs/UnderlyingSymbol.md)
 - [UnderlyingSymbolExchange](docs/UnderlyingSymbolExchange.md)
 - [UnderlyingSymbolType](docs/UnderlyingSymbolType.md)
 - [UnderlyingTokenizedAssetInstrument](docs/UnderlyingTokenizedAssetInstrument.md)
 - [UniversalActivity](docs/UniversalActivity.md)
 - [UniversalSymbol](docs/UniversalSymbol.md)
 - [UniversalSymbolNullable](docs/UniversalSymbolNullable.md)
 - [UserIDandSecret](docs/UserIDandSecret.md)
 - [ValidatedTradeBody](docs/ValidatedTradeBody.md)
 - [VestingScheduleEntry](docs/VestingScheduleEntry.md)


## Dependencies

- [RestSharp](https://www.nuget.org/packages/RestSharp) - 106.13.0 or later
- [Json.NET](https://www.nuget.org/packages/Newtonsoft.Json/) - 13.0.1 or later
- [JsonSubTypes](https://www.nuget.org/packages/JsonSubTypes/) - 1.8.0 or later
- [System.ComponentModel.Annotations](https://www.nuget.org/packages/System.ComponentModel.Annotations) - 5.0.0 or later

## Author
This C# package is automatically generated by [Konfig](https://konfigthis.com)

[dotnet-core-cli-tools]: https://docs.microsoft.com/en-us/dotnet/core/tools/
[nuget-cli]: https://docs.microsoft.com/en-us/nuget/tools/nuget-exe-cli-reference
[package-manager-console]: https://docs.microsoft.com/en-us/nuget/tools/package-manager-console
