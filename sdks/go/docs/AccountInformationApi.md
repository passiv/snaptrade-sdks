# APIClient.AccountInformationApi

All URIs are relative to *https://api.snaptrade.com*

Method | Path | Description
------------- | ------------- | -------------
[**GetAccountActivities**](AccountInformationApi.md#GetAccountActivities) | **Get** /accounts/{accountId}/activities | List account activities
[**GetAccountBalanceHistory**](AccountInformationApi.md#GetAccountBalanceHistory) | **Get** /accounts/{accountId}/balanceHistory | List historical account total value
[**GetAccountBalancesV2**](AccountInformationApi.md#GetAccountBalancesV2) | **Get** /accounts/{accountId}/balances/v2 | List account balances
[**GetAccountDetails**](AccountInformationApi.md#GetAccountDetails) | **Get** /accounts/{accountId}/details | Get account details
[**GetAccountOrder**](AccountInformationApi.md#GetAccountOrder) | **Get** /accounts/{accountId}/orders/{brokerageOrderId} | Get account order detail
[**GetAccountTransactions**](AccountInformationApi.md#GetAccountTransactions) | **Get** /accounts/{accountId}/transactions | List account transactions
[**GetAllAccountOrders**](AccountInformationApi.md#GetAllAccountOrders) | **Get** /accounts/{accountId}/orders/all | List all account orders
[**GetAllAccountPositions**](AccountInformationApi.md#GetAllAccountPositions) | **Get** /accounts/{accountId}/positions/all | List all account positions
[**GetAllAccountRecentOrders**](AccountInformationApi.md#GetAllAccountRecentOrders) | **Get** /accounts/{accountId}/orders/recent | List all account recent orders (last 24 hours only)
[**GetUserAccountBalance**](AccountInformationApi.md#GetUserAccountBalance) | **Get** /accounts/{accountId}/balances | List account balances (deprecated)
[**GetUserAccountDetails**](AccountInformationApi.md#GetUserAccountDetails) | **Get** /accounts/{accountId} | Get account detail
[**GetUserAccountOrderDetail**](AccountInformationApi.md#GetUserAccountOrderDetail) | **Post** /accounts/{accountId}/orders/details | Get account order detail
[**GetUserAccountOrders**](AccountInformationApi.md#GetUserAccountOrders) | **Get** /accounts/{accountId}/orders | List account orders
[**GetUserAccountRecentOrders**](AccountInformationApi.md#GetUserAccountRecentOrders) | **Get** /accounts/{accountId}/recentOrders | List account recent orders (last 24 hours only)
[**GetUserAccountReturnRates**](AccountInformationApi.md#GetUserAccountReturnRates) | **Get** /accounts/{accountId}/returnRates | List account rate of returns
[**GetUserHoldings**](AccountInformationApi.md#GetUserHoldings) | **Get** /accounts/{accountId}/holdings | List account holdings
[**ListAllUserAccounts**](AccountInformationApi.md#ListAllUserAccounts) | **Get** /accounts/all | List all user accounts
[**ListUserAccounts**](AccountInformationApi.md#ListUserAccounts) | **Get** /accounts | List user accounts
[**UpdateUserAccount**](AccountInformationApi.md#UpdateUserAccount) | **Put** /accounts/{accountId} | Update details of an investment account



## GetAccountActivities
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

List account activities



### Example

```go
package main

import (
    "fmt"
    "os"
        "time"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    request := client.AccountInformationApi.GetAccountActivities(
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
    )
    request.StartDate(Mon Jan 24 00:00:00 UTC 2022)
    request.EndDate(Mon Jan 24 00:00:00 UTC 2022)
    request.Offset(56)
    request.Limit(56)
    request.Type(""BUY,SELL,DIVIDEND"")
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.GetAccountActivities``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetAccountActivities`: PaginatedUniversalActivity
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.GetAccountActivities`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `PaginatedUniversalActivity.GetAccountActivities.Data`: %v\n", *resp.Data)
    fmt.Fprintf(os.Stdout, "Response from `PaginatedUniversalActivity.GetAccountActivities.Pagination`: %v\n", *resp.Pagination)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetAccountBalanceHistory

List historical account total value



### Example

```go
package main

import (
    "fmt"
    "os"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    request := client.AccountInformationApi.GetAccountBalanceHistory(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.GetAccountBalanceHistory``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetAccountBalanceHistory`: AccountValueHistoryResponse
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.GetAccountBalanceHistory`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `AccountValueHistoryResponse.GetAccountBalanceHistory.History`: %v\n", *resp.History)
    fmt.Fprintf(os.Stdout, "Response from `AccountValueHistoryResponse.GetAccountBalanceHistory.Currency`: %v\n", *resp.Currency)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetAccountBalancesV2

List account balances



### Example

```go
package main

import (
    "fmt"
    "os"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    request := client.AccountInformationApi.GetAccountBalancesV2(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.GetAccountBalancesV2``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetAccountBalancesV2`: AccountBalancesV2Response
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.GetAccountBalancesV2`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `AccountBalancesV2Response.GetAccountBalancesV2.AccountId`: %v\n", resp.AccountId)
    fmt.Fprintf(os.Stdout, "Response from `AccountBalancesV2Response.GetAccountBalancesV2.CashOrMargin`: %v\n", resp.CashOrMargin)
    fmt.Fprintf(os.Stdout, "Response from `AccountBalancesV2Response.GetAccountBalancesV2.NetValue`: %v\n", resp.NetValue)
    fmt.Fprintf(os.Stdout, "Response from `AccountBalancesV2Response.GetAccountBalancesV2.Cash`: %v\n", resp.Cash)
    fmt.Fprintf(os.Stdout, "Response from `AccountBalancesV2Response.GetAccountBalancesV2.BuyingPower`: %v\n", resp.BuyingPower)
    fmt.Fprintf(os.Stdout, "Response from `AccountBalancesV2Response.GetAccountBalancesV2.Margin`: %v\n", resp.Margin)
    fmt.Fprintf(os.Stdout, "Response from `AccountBalancesV2Response.GetAccountBalancesV2.DataFreshness`: %v\n", resp.DataFreshness)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetAccountDetails

Get account details



### Example

```go
package main

import (
    "fmt"
    "os"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    request := client.AccountInformationApi.GetAccountDetails(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.GetAccountDetails``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetAccountDetails`: ConnectionAccount
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.GetAccountDetails`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.Kind`: %v\n", resp.Kind)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.Id`: %v\n", resp.Id)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.ConnectionId`: %v\n", resp.ConnectionId)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.Status`: %v\n", *resp.Status)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.DisplayName`: %v\n", *resp.DisplayName)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.MaskedAccountNumber`: %v\n", resp.MaskedAccountNumber)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.InstitutionAccountId`: %v\n", *resp.InstitutionAccountId)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.InstitutionId`: %v\n", *resp.InstitutionId)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.OpeningDate`: %v\n", *resp.OpeningDate)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.FundingDate`: %v\n", *resp.FundingDate)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.SyncStatus`: %v\n", resp.SyncStatus)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.RawType`: %v\n", *resp.RawType)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.CashOrMargin`: %v\n", *resp.CashOrMargin)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.IsPaper`: %v\n", resp.IsPaper)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.NetValue`: %v\n", *resp.NetValue)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.MinimumPaymentAmount`: %v\n", *resp.MinimumPaymentAmount)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.AvailableCredit`: %v\n", *resp.AvailableCredit)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.NextPaymentDate`: %v\n", *resp.NextPaymentDate)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.PlanType`: %v\n", *resp.PlanType)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.VestedValue`: %v\n", *resp.VestedValue)
    fmt.Fprintf(os.Stdout, "Response from `ConnectionAccount.GetAccountDetails.UnvestedValue`: %v\n", *resp.UnvestedValue)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetAccountOrder

Get account order detail



### Example

```go
package main

import (
    "fmt"
    "os"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    request := client.AccountInformationApi.GetAccountOrder(
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
        ""66a033fa-da74-4fcf-b527-feefdec9257e"",
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.GetAccountOrder``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetAccountOrder`: AccountOrder
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.GetAccountOrder`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrder.GetAccountOrder.BrokerageOrderId`: %v\n", resp.BrokerageOrderId)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrder.GetAccountOrder.Status`: %v\n", resp.Status)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrder.GetAccountOrder.OrderType`: %v\n", resp.OrderType)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrder.GetAccountOrder.TimeInForce`: %v\n", resp.TimeInForce)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrder.GetAccountOrder.ExpiryDate`: %v\n", *resp.ExpiryDate)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrder.GetAccountOrder.PricedIn`: %v\n", *resp.PricedIn)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrder.GetAccountOrder.PriceEffect`: %v\n", resp.PriceEffect)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrder.GetAccountOrder.TotalQuantity`: %v\n", *resp.TotalQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrder.GetAccountOrder.FilledQuantity`: %v\n", *resp.FilledQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrder.GetAccountOrder.CanceledQuantity`: %v\n", *resp.CanceledQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrder.GetAccountOrder.OpenQuantity`: %v\n", *resp.OpenQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrder.GetAccountOrder.ExecutionPrice`: %v\n", *resp.ExecutionPrice)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrder.GetAccountOrder.TimePlaced`: %v\n", *resp.TimePlaced)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrder.GetAccountOrder.TimeUpdated`: %v\n", *resp.TimeUpdated)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrder.GetAccountOrder.TimeExecuted`: %v\n", *resp.TimeExecuted)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrder.GetAccountOrder.Group`: %v\n", *resp.Group)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrder.GetAccountOrder.Legs`: %v\n", resp.Legs)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetAccountTransactions

List account transactions



### Example

```go
package main

import (
    "fmt"
    "os"
        "time"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    request := client.AccountInformationApi.GetAccountTransactions(
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
    )
    request.StartDate(Mon Jan 24 00:00:00 UTC 2022)
    request.EndDate(Mon Jan 24 00:00:00 UTC 2022)
    request.Type(""BUY,DIVIDEND"")
    request.Offset(0)
    request.Limit(1000)
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.GetAccountTransactions``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetAccountTransactions`: AccountTransactionsResponse
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.GetAccountTransactions`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `AccountTransactionsResponse.GetAccountTransactions.Data`: %v\n", resp.Data)
    fmt.Fprintf(os.Stdout, "Response from `AccountTransactionsResponse.GetAccountTransactions.Pagination`: %v\n", resp.Pagination)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetAllAccountOrders

List all account orders



### Example

```go
package main

import (
    "fmt"
    "os"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    request := client.AccountInformationApi.GetAllAccountOrders(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
    )
    request.State("state_example")
    request.Days(30)
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.GetAllAccountOrders``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetAllAccountOrders`: AllAccountOrdersResponse
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.GetAllAccountOrders`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `AllAccountOrdersResponse.GetAllAccountOrders.Results`: %v\n", resp.Results)
    fmt.Fprintf(os.Stdout, "Response from `AllAccountOrdersResponse.GetAllAccountOrders.DataFreshness`: %v\n", resp.DataFreshness)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetAllAccountPositions

List all account positions



### Example

```go
package main

import (
    "fmt"
    "os"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    request := client.AccountInformationApi.GetAllAccountPositions(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.GetAllAccountPositions``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetAllAccountPositions`: AllAccountPositionsResponse
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.GetAllAccountPositions`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `AllAccountPositionsResponse.GetAllAccountPositions.Results`: %v\n", resp.Results)
    fmt.Fprintf(os.Stdout, "Response from `AllAccountPositionsResponse.GetAllAccountPositions.DataFreshness`: %v\n", resp.DataFreshness)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetAllAccountRecentOrders

List all account recent orders (last 24 hours only)



### Example

```go
package main

import (
    "fmt"
    "os"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    request := client.AccountInformationApi.GetAllAccountRecentOrders(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
    )
    request.OnlyExecuted(true)
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.GetAllAccountRecentOrders``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetAllAccountRecentOrders`: AllAccountOrdersResponse
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.GetAllAccountRecentOrders`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `AllAccountOrdersResponse.GetAllAccountRecentOrders.Results`: %v\n", resp.Results)
    fmt.Fprintf(os.Stdout, "Response from `AllAccountOrdersResponse.GetAllAccountRecentOrders.DataFreshness`: %v\n", resp.DataFreshness)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetUserAccountBalance
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

List account balances (deprecated)



### Example

```go
package main

import (
    "fmt"
    "os"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    request := client.AccountInformationApi.GetUserAccountBalance(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.GetUserAccountBalance``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetUserAccountBalance`: []Balance
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.GetUserAccountBalance`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `Balance.GetUserAccountBalance.Currency`: %v\n", *resp.Currency)
    fmt.Fprintf(os.Stdout, "Response from `Balance.GetUserAccountBalance.Cash`: %v\n", *resp.Cash)
    fmt.Fprintf(os.Stdout, "Response from `Balance.GetUserAccountBalance.BuyingPower`: %v\n", *resp.BuyingPower)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetUserAccountDetails
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

Get account detail



### Example

```go
package main

import (
    "fmt"
    "os"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    request := client.AccountInformationApi.GetUserAccountDetails(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.GetUserAccountDetails``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetUserAccountDetails`: Account
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.GetUserAccountDetails`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `Account.GetUserAccountDetails.Id`: %v\n", resp.Id)
    fmt.Fprintf(os.Stdout, "Response from `Account.GetUserAccountDetails.BrokerageAuthorization`: %v\n", resp.BrokerageAuthorization)
    fmt.Fprintf(os.Stdout, "Response from `Account.GetUserAccountDetails.Name`: %v\n", resp.Name)
    fmt.Fprintf(os.Stdout, "Response from `Account.GetUserAccountDetails.Number`: %v\n", resp.Number)
    fmt.Fprintf(os.Stdout, "Response from `Account.GetUserAccountDetails.InstitutionAccountId`: %v\n", *resp.InstitutionAccountId)
    fmt.Fprintf(os.Stdout, "Response from `Account.GetUserAccountDetails.InstitutionName`: %v\n", resp.InstitutionName)
    fmt.Fprintf(os.Stdout, "Response from `Account.GetUserAccountDetails.CreatedDate`: %v\n", resp.CreatedDate)
    fmt.Fprintf(os.Stdout, "Response from `Account.GetUserAccountDetails.FundingDate`: %v\n", *resp.FundingDate)
    fmt.Fprintf(os.Stdout, "Response from `Account.GetUserAccountDetails.OpeningDate`: %v\n", *resp.OpeningDate)
    fmt.Fprintf(os.Stdout, "Response from `Account.GetUserAccountDetails.SyncStatus`: %v\n", resp.SyncStatus)
    fmt.Fprintf(os.Stdout, "Response from `Account.GetUserAccountDetails.Balance`: %v\n", resp.Balance)
    fmt.Fprintf(os.Stdout, "Response from `Account.GetUserAccountDetails.Status`: %v\n", *resp.Status)
    fmt.Fprintf(os.Stdout, "Response from `Account.GetUserAccountDetails.RawType`: %v\n", *resp.RawType)
    fmt.Fprintf(os.Stdout, "Response from `Account.GetUserAccountDetails.AccountCategory`: %v\n", *resp.AccountCategory)
    fmt.Fprintf(os.Stdout, "Response from `Account.GetUserAccountDetails.Meta`: %v\n", *resp.Meta)
    fmt.Fprintf(os.Stdout, "Response from `Account.GetUserAccountDetails.PortfolioGroup`: %v\n", *resp.PortfolioGroup)
    fmt.Fprintf(os.Stdout, "Response from `Account.GetUserAccountDetails.CashRestrictions`: %v\n", *resp.CashRestrictions)
    fmt.Fprintf(os.Stdout, "Response from `Account.GetUserAccountDetails.IsPaper`: %v\n", resp.IsPaper)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetUserAccountOrderDetail
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

Get account order detail



### Example

```go
package main

import (
    "fmt"
    "os"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    
    accountInformationGetUserAccountOrderDetailRequest := *snaptrade.NewAccountInformationGetUserAccountOrderDetailRequest(
        "66a033fa-da74-4fcf-b527-feefdec9257e",
    )
    
    request := client.AccountInformationApi.GetUserAccountOrderDetail(
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        accountInformationGetUserAccountOrderDetailRequest,
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.GetUserAccountOrderDetail``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetUserAccountOrderDetail`: AccountOrderRecord
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.GetUserAccountOrderDetail`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.BrokerageOrderId`: %v\n", *resp.BrokerageOrderId)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.BrokerageGroupOrderId`: %v\n", *resp.BrokerageGroupOrderId)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.OrderRole`: %v\n", *resp.OrderRole)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.Status`: %v\n", *resp.Status)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.UniversalSymbol`: %v\n", *resp.UniversalSymbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.OptionSymbol`: %v\n", *resp.OptionSymbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.QuoteUniversalSymbol`: %v\n", *resp.QuoteUniversalSymbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.QuoteCurrency`: %v\n", *resp.QuoteCurrency)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.Action`: %v\n", *resp.Action)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.TotalQuantity`: %v\n", *resp.TotalQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.OpenQuantity`: %v\n", *resp.OpenQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.CanceledQuantity`: %v\n", *resp.CanceledQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.FilledQuantity`: %v\n", *resp.FilledQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.ExecutionPrice`: %v\n", *resp.ExecutionPrice)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.LimitPrice`: %v\n", *resp.LimitPrice)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.StopPrice`: %v\n", *resp.StopPrice)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.TrailingStop`: %v\n", *resp.TrailingStop)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.OrderType`: %v\n", *resp.OrderType)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.TimeInForce`: %v\n", *resp.TimeInForce)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.TimePlaced`: %v\n", *resp.TimePlaced)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.TimeUpdated`: %v\n", *resp.TimeUpdated)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.TimeExecuted`: %v\n", *resp.TimeExecuted)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.ExpiryDate`: %v\n", *resp.ExpiryDate)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.Symbol`: %v\n", *resp.Symbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrderDetail.ChildBrokerageOrderIds`: %v\n", *resp.ChildBrokerageOrderIds)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetUserAccountOrders
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

List account orders



### Example

```go
package main

import (
    "fmt"
    "os"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    request := client.AccountInformationApi.GetUserAccountOrders(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
    )
    request.State("state_example")
    request.Days(30)
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.GetUserAccountOrders``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetUserAccountOrders`: []AccountOrderRecord
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.GetUserAccountOrders`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.BrokerageOrderId`: %v\n", *resp.BrokerageOrderId)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.BrokerageGroupOrderId`: %v\n", *resp.BrokerageGroupOrderId)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.OrderRole`: %v\n", *resp.OrderRole)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.Status`: %v\n", *resp.Status)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.UniversalSymbol`: %v\n", *resp.UniversalSymbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.OptionSymbol`: %v\n", *resp.OptionSymbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.QuoteUniversalSymbol`: %v\n", *resp.QuoteUniversalSymbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.QuoteCurrency`: %v\n", *resp.QuoteCurrency)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.Action`: %v\n", *resp.Action)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.TotalQuantity`: %v\n", *resp.TotalQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.OpenQuantity`: %v\n", *resp.OpenQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.CanceledQuantity`: %v\n", *resp.CanceledQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.FilledQuantity`: %v\n", *resp.FilledQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.ExecutionPrice`: %v\n", *resp.ExecutionPrice)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.LimitPrice`: %v\n", *resp.LimitPrice)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.StopPrice`: %v\n", *resp.StopPrice)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.TrailingStop`: %v\n", *resp.TrailingStop)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.OrderType`: %v\n", *resp.OrderType)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.TimeInForce`: %v\n", *resp.TimeInForce)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.TimePlaced`: %v\n", *resp.TimePlaced)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.TimeUpdated`: %v\n", *resp.TimeUpdated)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.TimeExecuted`: %v\n", *resp.TimeExecuted)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.ExpiryDate`: %v\n", *resp.ExpiryDate)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.Symbol`: %v\n", *resp.Symbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.GetUserAccountOrders.ChildBrokerageOrderIds`: %v\n", *resp.ChildBrokerageOrderIds)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetUserAccountRecentOrders
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

List account recent orders (last 24 hours only)



### Example

```go
package main

import (
    "fmt"
    "os"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    request := client.AccountInformationApi.GetUserAccountRecentOrders(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
    )
    request.OnlyExecuted(true)
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.GetUserAccountRecentOrders``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetUserAccountRecentOrders`: RecentOrdersResponse
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.GetUserAccountRecentOrders`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `RecentOrdersResponse.GetUserAccountRecentOrders.Orders`: %v\n", *resp.Orders)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetUserAccountReturnRates

List account rate of returns



### Example

```go
package main

import (
    "fmt"
    "os"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    request := client.AccountInformationApi.GetUserAccountReturnRates(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
    )
    request.Timeframes(""ALL,1Y"")
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.GetUserAccountReturnRates``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetUserAccountReturnRates`: RateOfReturnResponse
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.GetUserAccountReturnRates`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `RateOfReturnResponse.GetUserAccountReturnRates.Data`: %v\n", *resp.Data)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetUserHoldings
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

List account holdings



### Example

```go
package main

import (
    "fmt"
    "os"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    request := client.AccountInformationApi.GetUserHoldings(
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.GetUserHoldings``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetUserHoldings`: AccountHoldingsAccount
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.GetUserHoldings`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `AccountHoldingsAccount.GetUserHoldings.Account`: %v\n", *resp.Account)
    fmt.Fprintf(os.Stdout, "Response from `AccountHoldingsAccount.GetUserHoldings.Balances`: %v\n", *resp.Balances)
    fmt.Fprintf(os.Stdout, "Response from `AccountHoldingsAccount.GetUserHoldings.Positions`: %v\n", *resp.Positions)
    fmt.Fprintf(os.Stdout, "Response from `AccountHoldingsAccount.GetUserHoldings.OptionPositions`: %v\n", *resp.OptionPositions)
    fmt.Fprintf(os.Stdout, "Response from `AccountHoldingsAccount.GetUserHoldings.Orders`: %v\n", *resp.Orders)
    fmt.Fprintf(os.Stdout, "Response from `AccountHoldingsAccount.GetUserHoldings.TotalValue`: %v\n", *resp.TotalValue)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ListAllUserAccounts

List all user accounts



### Example

```go
package main

import (
    "fmt"
    "os"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    request := client.AccountInformationApi.ListAllUserAccounts(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.ListAllUserAccounts``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `ListAllUserAccounts`: AllUserAccountsResponse
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.ListAllUserAccounts`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `AllUserAccountsResponse.ListAllUserAccounts.Results`: %v\n", resp.Results)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ListUserAccounts
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

List user accounts



### Example

```go
package main

import (
    "fmt"
    "os"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    request := client.AccountInformationApi.ListUserAccounts(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.ListUserAccounts``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `ListUserAccounts`: []Account
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.ListUserAccounts`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `Account.ListUserAccounts.Id`: %v\n", resp.Id)
    fmt.Fprintf(os.Stdout, "Response from `Account.ListUserAccounts.BrokerageAuthorization`: %v\n", resp.BrokerageAuthorization)
    fmt.Fprintf(os.Stdout, "Response from `Account.ListUserAccounts.Name`: %v\n", resp.Name)
    fmt.Fprintf(os.Stdout, "Response from `Account.ListUserAccounts.Number`: %v\n", resp.Number)
    fmt.Fprintf(os.Stdout, "Response from `Account.ListUserAccounts.InstitutionAccountId`: %v\n", *resp.InstitutionAccountId)
    fmt.Fprintf(os.Stdout, "Response from `Account.ListUserAccounts.InstitutionName`: %v\n", resp.InstitutionName)
    fmt.Fprintf(os.Stdout, "Response from `Account.ListUserAccounts.CreatedDate`: %v\n", resp.CreatedDate)
    fmt.Fprintf(os.Stdout, "Response from `Account.ListUserAccounts.FundingDate`: %v\n", *resp.FundingDate)
    fmt.Fprintf(os.Stdout, "Response from `Account.ListUserAccounts.OpeningDate`: %v\n", *resp.OpeningDate)
    fmt.Fprintf(os.Stdout, "Response from `Account.ListUserAccounts.SyncStatus`: %v\n", resp.SyncStatus)
    fmt.Fprintf(os.Stdout, "Response from `Account.ListUserAccounts.Balance`: %v\n", resp.Balance)
    fmt.Fprintf(os.Stdout, "Response from `Account.ListUserAccounts.Status`: %v\n", *resp.Status)
    fmt.Fprintf(os.Stdout, "Response from `Account.ListUserAccounts.RawType`: %v\n", *resp.RawType)
    fmt.Fprintf(os.Stdout, "Response from `Account.ListUserAccounts.AccountCategory`: %v\n", *resp.AccountCategory)
    fmt.Fprintf(os.Stdout, "Response from `Account.ListUserAccounts.Meta`: %v\n", *resp.Meta)
    fmt.Fprintf(os.Stdout, "Response from `Account.ListUserAccounts.PortfolioGroup`: %v\n", *resp.PortfolioGroup)
    fmt.Fprintf(os.Stdout, "Response from `Account.ListUserAccounts.CashRestrictions`: %v\n", *resp.CashRestrictions)
    fmt.Fprintf(os.Stdout, "Response from `Account.ListUserAccounts.IsPaper`: %v\n", resp.IsPaper)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## UpdateUserAccount

Update details of an investment account



### Example

```go
package main

import (
    "fmt"
    "os"
    snaptrade "github.com/passiv/snaptrade-sdks/sdks/go"
)

func main() {
    configuration := snaptrade.NewConfiguration()
    configuration.SetPartnerClientId(os.Getenv("SNAPTRADE_CLIENT_ID"))
    configuration.SetConsumerKey(os.Getenv("SNAPTRADE_CONSUMER_KEY"))
    client := snaptrade.NewAPIClient(configuration)

    request := client.AccountInformationApi.UpdateUserAccount(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        ""38400000-8cf0-11bd-b23e-10b96e4ef00d"",
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `AccountInformationApi.UpdateUserAccount``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `UpdateUserAccount`: []Account
    fmt.Fprintf(os.Stdout, "Response from `AccountInformationApi.UpdateUserAccount`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `Account.UpdateUserAccount.Id`: %v\n", resp.Id)
    fmt.Fprintf(os.Stdout, "Response from `Account.UpdateUserAccount.BrokerageAuthorization`: %v\n", resp.BrokerageAuthorization)
    fmt.Fprintf(os.Stdout, "Response from `Account.UpdateUserAccount.Name`: %v\n", resp.Name)
    fmt.Fprintf(os.Stdout, "Response from `Account.UpdateUserAccount.Number`: %v\n", resp.Number)
    fmt.Fprintf(os.Stdout, "Response from `Account.UpdateUserAccount.InstitutionAccountId`: %v\n", *resp.InstitutionAccountId)
    fmt.Fprintf(os.Stdout, "Response from `Account.UpdateUserAccount.InstitutionName`: %v\n", resp.InstitutionName)
    fmt.Fprintf(os.Stdout, "Response from `Account.UpdateUserAccount.CreatedDate`: %v\n", resp.CreatedDate)
    fmt.Fprintf(os.Stdout, "Response from `Account.UpdateUserAccount.FundingDate`: %v\n", *resp.FundingDate)
    fmt.Fprintf(os.Stdout, "Response from `Account.UpdateUserAccount.OpeningDate`: %v\n", *resp.OpeningDate)
    fmt.Fprintf(os.Stdout, "Response from `Account.UpdateUserAccount.SyncStatus`: %v\n", resp.SyncStatus)
    fmt.Fprintf(os.Stdout, "Response from `Account.UpdateUserAccount.Balance`: %v\n", resp.Balance)
    fmt.Fprintf(os.Stdout, "Response from `Account.UpdateUserAccount.Status`: %v\n", *resp.Status)
    fmt.Fprintf(os.Stdout, "Response from `Account.UpdateUserAccount.RawType`: %v\n", *resp.RawType)
    fmt.Fprintf(os.Stdout, "Response from `Account.UpdateUserAccount.AccountCategory`: %v\n", *resp.AccountCategory)
    fmt.Fprintf(os.Stdout, "Response from `Account.UpdateUserAccount.Meta`: %v\n", *resp.Meta)
    fmt.Fprintf(os.Stdout, "Response from `Account.UpdateUserAccount.PortfolioGroup`: %v\n", *resp.PortfolioGroup)
    fmt.Fprintf(os.Stdout, "Response from `Account.UpdateUserAccount.CashRestrictions`: %v\n", *resp.CashRestrictions)
    fmt.Fprintf(os.Stdout, "Response from `Account.UpdateUserAccount.IsPaper`: %v\n", resp.IsPaper)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

