# APIClient.TradingApi

All URIs are relative to *https://api.snaptrade.com*

Method | Path | Description
------------- | ------------- | -------------
[**CancelOrder**](TradingApi.md#CancelOrder) | **Post** /accounts/{accountId}/trading/cancel | Cancel order
[**GetCryptocurrencyPairQuote**](TradingApi.md#GetCryptocurrencyPairQuote) | **Get** /accounts/{accountId}/trading/instruments/cryptocurrencyPairs/{instrumentSymbol}/quote | Get crypto pair quote
[**GetOptionImpact**](TradingApi.md#GetOptionImpact) | **Post** /accounts/{accountId}/trading/options/impact | Get option order impact
[**GetOrderImpact**](TradingApi.md#GetOrderImpact) | **Post** /trade/impact | Check equity order impact
[**GetUserAccountOptionQuotes**](TradingApi.md#GetUserAccountOptionQuotes) | **Get** /accounts/{accountId}/quotes/options | Get option quote
[**GetUserAccountQuotes**](TradingApi.md#GetUserAccountQuotes) | **Get** /accounts/{accountId}/quotes | Get equity symbol quotes
[**PlaceComplexOrder**](TradingApi.md#PlaceComplexOrder) | **Post** /accounts/{accountId}/trading/complex | Place complex order
[**PlaceCryptoOrder**](TradingApi.md#PlaceCryptoOrder) | **Post** /accounts/{accountId}/trading/crypto | Place crypto order
[**PlaceForceOrder**](TradingApi.md#PlaceForceOrder) | **Post** /trade/place | Place equity order
[**PlaceMlegOrder**](TradingApi.md#PlaceMlegOrder) | **Post** /accounts/{accountId}/trading/options | Place option order
[**PlaceOrder**](TradingApi.md#PlaceOrder) | **Post** /trade/{tradeId} | Place checked equity order
[**PlaceSimpleOrder**](TradingApi.md#PlaceSimpleOrder) | **Post** /accounts/{accountId}/trading/simple | Place a simple order (beta)
[**PreviewCryptoOrder**](TradingApi.md#PreviewCryptoOrder) | **Post** /accounts/{accountId}/trading/crypto/preview | Preview crypto order
[**ReplaceOrder**](TradingApi.md#ReplaceOrder) | **Post** /accounts/{accountId}/trading/replace | Replace order
[**SearchCryptocurrencyPairInstruments**](TradingApi.md#SearchCryptocurrencyPairInstruments) | **Get** /accounts/{accountId}/trading/instruments/cryptocurrencyPairs | Get crypto pairs



## CancelOrder

Cancel order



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
    
    request := client.TradingApi.CancelOrder(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
        accountInformationGetUserAccountOrderDetailRequest,
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `TradingApi.CancelOrder``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `CancelOrder`: CancelOrderResponse
    fmt.Fprintf(os.Stdout, "Response from `TradingApi.CancelOrder`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `CancelOrderResponse.CancelOrder.BrokerageOrderId`: %v\n", resp.BrokerageOrderId)
    fmt.Fprintf(os.Stdout, "Response from `CancelOrderResponse.CancelOrder.RawResponse`: %v\n", *resp.RawResponse)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetCryptocurrencyPairQuote

Get crypto pair quote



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

    request := client.TradingApi.GetCryptocurrencyPairQuote(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
        ""BTC-USD"",
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `TradingApi.GetCryptocurrencyPairQuote``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetCryptocurrencyPairQuote`: CryptocurrencyPairQuote
    fmt.Fprintf(os.Stdout, "Response from `TradingApi.GetCryptocurrencyPairQuote`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `CryptocurrencyPairQuote.GetCryptocurrencyPairQuote.Bid`: %v\n", resp.Bid)
    fmt.Fprintf(os.Stdout, "Response from `CryptocurrencyPairQuote.GetCryptocurrencyPairQuote.Ask`: %v\n", resp.Ask)
    fmt.Fprintf(os.Stdout, "Response from `CryptocurrencyPairQuote.GetCryptocurrencyPairQuote.Mid`: %v\n", *resp.Mid)
    fmt.Fprintf(os.Stdout, "Response from `CryptocurrencyPairQuote.GetCryptocurrencyPairQuote.Timestamp`: %v\n", *resp.Timestamp)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetOptionImpact

Get option order impact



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

    
    mlegTradeForm := *snaptrade.NewMlegTradeForm(
        null,
        null,
        null,
    )
    mlegTradeForm.SetClientOrderId("3e8b682d-c901-4b2d-a67f-70f73b04a29e")
    mlegTradeForm.SetLimitPrice("")
    mlegTradeForm.SetStopPrice("")
    mlegTradeForm.SetPriceEffect(DEBIT)
    
    request := client.TradingApi.GetOptionImpact(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
        mlegTradeForm,
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `TradingApi.GetOptionImpact``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetOptionImpact`: OptionImpact
    fmt.Fprintf(os.Stdout, "Response from `TradingApi.GetOptionImpact`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `OptionImpact.GetOptionImpact.EstimatedCashChange`: %v\n", *resp.EstimatedCashChange)
    fmt.Fprintf(os.Stdout, "Response from `OptionImpact.GetOptionImpact.CashChangeDirection`: %v\n", *resp.CashChangeDirection)
    fmt.Fprintf(os.Stdout, "Response from `OptionImpact.GetOptionImpact.EstimatedFeeTotal`: %v\n", *resp.EstimatedFeeTotal)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetOrderImpact

Check equity order impact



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

    notionalValue := *snaptrade.NewNotionalValueNullable()
    
    manualTradeForm := *snaptrade.NewManualTradeForm(
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
        null,
        "2bcd7cc3-e922-4976-bce1-9858296801c3",
        null,
        null,
    )
    manualTradeForm.SetPrice(31.33)
    manualTradeForm.SetStop(31.33)
    manualTradeForm.SetUnits(10.5)
    manualTradeForm.SetNotionalValue(notionalValue)
    
    request := client.TradingApi.GetOrderImpact(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        manualTradeForm,
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `TradingApi.GetOrderImpact``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetOrderImpact`: ManualTradeAndImpact
    fmt.Fprintf(os.Stdout, "Response from `TradingApi.GetOrderImpact`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `ManualTradeAndImpact.GetOrderImpact.Trade`: %v\n", *resp.Trade)
    fmt.Fprintf(os.Stdout, "Response from `ManualTradeAndImpact.GetOrderImpact.TradeImpacts`: %v\n", *resp.TradeImpacts)
    fmt.Fprintf(os.Stdout, "Response from `ManualTradeAndImpact.GetOrderImpact.CombinedRemainingBalance`: %v\n", *resp.CombinedRemainingBalance)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetUserAccountOptionQuotes
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

Get option quote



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

    request := client.TradingApi.GetUserAccountOptionQuotes(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
        ""AAPL  251219C00150000"",
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `TradingApi.GetUserAccountOptionQuotes``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetUserAccountOptionQuotes`: OptionQuote
    fmt.Fprintf(os.Stdout, "Response from `TradingApi.GetUserAccountOptionQuotes`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `OptionQuote.GetUserAccountOptionQuotes.Symbol`: %v\n", *resp.Symbol)
    fmt.Fprintf(os.Stdout, "Response from `OptionQuote.GetUserAccountOptionQuotes.SyntheticPrice`: %v\n", *resp.SyntheticPrice)
    fmt.Fprintf(os.Stdout, "Response from `OptionQuote.GetUserAccountOptionQuotes.ImpliedVolatility`: %v\n", *resp.ImpliedVolatility)
    fmt.Fprintf(os.Stdout, "Response from `OptionQuote.GetUserAccountOptionQuotes.Timestamp`: %v\n", *resp.Timestamp)
    fmt.Fprintf(os.Stdout, "Response from `OptionQuote.GetUserAccountOptionQuotes.Greeks`: %v\n", *resp.Greeks)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## GetUserAccountQuotes

Get equity symbol quotes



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

    request := client.TradingApi.GetUserAccountQuotes(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "symbols_example",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
    )
    request.UseTicker(true)
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `TradingApi.GetUserAccountQuotes``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `GetUserAccountQuotes`: []SymbolsQuotesInner
    fmt.Fprintf(os.Stdout, "Response from `TradingApi.GetUserAccountQuotes`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `SymbolsQuotesInner.GetUserAccountQuotes.Symbol`: %v\n", *resp.Symbol)
    fmt.Fprintf(os.Stdout, "Response from `SymbolsQuotesInner.GetUserAccountQuotes.LastTradePrice`: %v\n", *resp.LastTradePrice)
    fmt.Fprintf(os.Stdout, "Response from `SymbolsQuotesInner.GetUserAccountQuotes.BidPrice`: %v\n", *resp.BidPrice)
    fmt.Fprintf(os.Stdout, "Response from `SymbolsQuotesInner.GetUserAccountQuotes.AskPrice`: %v\n", *resp.AskPrice)
    fmt.Fprintf(os.Stdout, "Response from `SymbolsQuotesInner.GetUserAccountQuotes.BidSize`: %v\n", *resp.BidSize)
    fmt.Fprintf(os.Stdout, "Response from `SymbolsQuotesInner.GetUserAccountQuotes.AskSize`: %v\n", *resp.AskSize)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## PlaceComplexOrder

Place complex order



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

    
    manualTradeFormComplex := *snaptrade.NewManualTradeFormComplex(
        "OTO",
        null,
    )
    manualTradeFormComplex.SetClientOrderId("550e8400-e29b-41d4-a716-446655440000")
    
    request := client.TradingApi.PlaceComplexOrder(
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        manualTradeFormComplex,
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `TradingApi.PlaceComplexOrder``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `PlaceComplexOrder`: ComplexOrderResponse
    fmt.Fprintf(os.Stdout, "Response from `TradingApi.PlaceComplexOrder`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `ComplexOrderResponse.PlaceComplexOrder.Type`: %v\n", *resp.Type)
    fmt.Fprintf(os.Stdout, "Response from `ComplexOrderResponse.PlaceComplexOrder.BrokerageGroupOrderId`: %v\n", *resp.BrokerageGroupOrderId)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## PlaceCryptoOrder

Place crypto order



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

    instrument := *snaptrade.NewCryptoTradingInstrument()
    
    cryptoOrderForm := *snaptrade.NewCryptoOrderForm(
        instrument,
        null,
        "null",
        "null",
        "123.45",
    )
    cryptoOrderForm.SetLimitPrice("123.45")
    cryptoOrderForm.SetStopPrice("123.45")
    cryptoOrderForm.SetPostOnly(false)
    cryptoOrderForm.SetExpirationDate(2024-01-01T00:00Z)
    
    request := client.TradingApi.PlaceCryptoOrder(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
        cryptoOrderForm,
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `TradingApi.PlaceCryptoOrder``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `PlaceCryptoOrder`: OrderUpdatedResponse
    fmt.Fprintf(os.Stdout, "Response from `TradingApi.PlaceCryptoOrder`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `OrderUpdatedResponse.PlaceCryptoOrder.BrokerageOrderId`: %v\n", resp.BrokerageOrderId)
    fmt.Fprintf(os.Stdout, "Response from `OrderUpdatedResponse.PlaceCryptoOrder.Order`: %v\n", *resp.Order)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## PlaceForceOrder

Place equity order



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

    notionalValue := *snaptrade.NewNotionalValueNullable()
    
    manualTradeFormWithOptions := *snaptrade.NewManualTradeFormWithOptions(
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
        null,
        null,
        null,
    )
    manualTradeFormWithOptions.SetUniversalSymbolId("2bcd7cc3-e922-4976-bce1-9858296801c3")
    manualTradeFormWithOptions.SetSymbol("AAPL")
    manualTradeFormWithOptions.SetTradingSession(null)
    manualTradeFormWithOptions.SetExpiryDate(2026-08-21T23:27:55.027Z)
    manualTradeFormWithOptions.SetPrice(31.33)
    manualTradeFormWithOptions.SetStop(31.33)
    manualTradeFormWithOptions.SetUnits(10.5)
    manualTradeFormWithOptions.SetNotionalValue(notionalValue)
    manualTradeFormWithOptions.SetClientOrderId("550e8400-e29b-41d4-a716-446655440000")
    
    request := client.TradingApi.PlaceForceOrder(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        manualTradeFormWithOptions,
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `TradingApi.PlaceForceOrder``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `PlaceForceOrder`: AccountOrderRecord
    fmt.Fprintf(os.Stdout, "Response from `TradingApi.PlaceForceOrder`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.BrokerageOrderId`: %v\n", *resp.BrokerageOrderId)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.BrokerageGroupOrderId`: %v\n", *resp.BrokerageGroupOrderId)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.OrderRole`: %v\n", *resp.OrderRole)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.Status`: %v\n", *resp.Status)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.UniversalSymbol`: %v\n", *resp.UniversalSymbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.OptionSymbol`: %v\n", *resp.OptionSymbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.QuoteUniversalSymbol`: %v\n", *resp.QuoteUniversalSymbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.QuoteCurrency`: %v\n", *resp.QuoteCurrency)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.Action`: %v\n", *resp.Action)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.TotalQuantity`: %v\n", *resp.TotalQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.OpenQuantity`: %v\n", *resp.OpenQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.CanceledQuantity`: %v\n", *resp.CanceledQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.FilledQuantity`: %v\n", *resp.FilledQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.ExecutionPrice`: %v\n", *resp.ExecutionPrice)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.LimitPrice`: %v\n", *resp.LimitPrice)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.StopPrice`: %v\n", *resp.StopPrice)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.TrailingStop`: %v\n", *resp.TrailingStop)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.OrderType`: %v\n", *resp.OrderType)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.TimeInForce`: %v\n", *resp.TimeInForce)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.TimePlaced`: %v\n", *resp.TimePlaced)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.TimeUpdated`: %v\n", *resp.TimeUpdated)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.TimeExecuted`: %v\n", *resp.TimeExecuted)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.ExpiryDate`: %v\n", *resp.ExpiryDate)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.Symbol`: %v\n", *resp.Symbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceForceOrder.ChildBrokerageOrderIds`: %v\n", *resp.ChildBrokerageOrderIds)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## PlaceMlegOrder

Place option order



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

    
    mlegTradeForm := *snaptrade.NewMlegTradeForm(
        null,
        null,
        null,
    )
    mlegTradeForm.SetClientOrderId("3e8b682d-c901-4b2d-a67f-70f73b04a29e")
    mlegTradeForm.SetLimitPrice("")
    mlegTradeForm.SetStopPrice("")
    mlegTradeForm.SetPriceEffect(DEBIT)
    
    request := client.TradingApi.PlaceMlegOrder(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
        mlegTradeForm,
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `TradingApi.PlaceMlegOrder``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `PlaceMlegOrder`: MlegOrderResponse
    fmt.Fprintf(os.Stdout, "Response from `TradingApi.PlaceMlegOrder`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `MlegOrderResponse.PlaceMlegOrder.BrokerageOrderId`: %v\n", resp.BrokerageOrderId)
    fmt.Fprintf(os.Stdout, "Response from `MlegOrderResponse.PlaceMlegOrder.Orders`: %v\n", resp.Orders)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## PlaceOrder

Place checked equity order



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

    
    validatedTradeBody := *snaptrade.NewValidatedTradeBody()
    validatedTradeBody.SetWaitToConfirm(true)
    
    request := client.TradingApi.PlaceOrder(
        "139e307a-82f7-4402-b39e-4da7baa87758",
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
    )
    request.ValidatedTradeBody(validatedTradeBody)
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `TradingApi.PlaceOrder``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `PlaceOrder`: AccountOrderRecord
    fmt.Fprintf(os.Stdout, "Response from `TradingApi.PlaceOrder`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.BrokerageOrderId`: %v\n", *resp.BrokerageOrderId)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.BrokerageGroupOrderId`: %v\n", *resp.BrokerageGroupOrderId)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.OrderRole`: %v\n", *resp.OrderRole)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.Status`: %v\n", *resp.Status)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.UniversalSymbol`: %v\n", *resp.UniversalSymbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.OptionSymbol`: %v\n", *resp.OptionSymbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.QuoteUniversalSymbol`: %v\n", *resp.QuoteUniversalSymbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.QuoteCurrency`: %v\n", *resp.QuoteCurrency)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.Action`: %v\n", *resp.Action)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.TotalQuantity`: %v\n", *resp.TotalQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.OpenQuantity`: %v\n", *resp.OpenQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.CanceledQuantity`: %v\n", *resp.CanceledQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.FilledQuantity`: %v\n", *resp.FilledQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.ExecutionPrice`: %v\n", *resp.ExecutionPrice)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.LimitPrice`: %v\n", *resp.LimitPrice)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.StopPrice`: %v\n", *resp.StopPrice)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.TrailingStop`: %v\n", *resp.TrailingStop)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.OrderType`: %v\n", *resp.OrderType)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.TimeInForce`: %v\n", *resp.TimeInForce)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.TimePlaced`: %v\n", *resp.TimePlaced)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.TimeUpdated`: %v\n", *resp.TimeUpdated)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.TimeExecuted`: %v\n", *resp.TimeExecuted)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.ExpiryDate`: %v\n", *resp.ExpiryDate)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.Symbol`: %v\n", *resp.Symbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.PlaceOrder.ChildBrokerageOrderIds`: %v\n", *resp.ChildBrokerageOrderIds)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## PlaceSimpleOrder

Place a simple order (beta)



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

    limitPrice := *snaptrade.Newfloat64()
    stopPrice := *snaptrade.Newfloat64()
    clientOrderId := *snaptrade.Newstring()
    notionalValue := *snaptrade.Newfloat64()
    
    simpleTradeForm := *snaptrade.NewSimpleTradeForm(
        "STOP_LIMIT",
        "DAY",
        null,
    )
    simpleTradeForm.SetLimitPrice(limitPrice)
    simpleTradeForm.SetStopPrice(stopPrice)
    simpleTradeForm.SetPriceEffect("DEBIT")
    simpleTradeForm.SetClientOrderId(clientOrderId)
    simpleTradeForm.SetExpiryDate(2026-12-18T20:00Z)
    simpleTradeForm.SetNotionalValue(notionalValue)
    simpleTradeForm.SetTradingSession("REGULAR")
    
    request := client.TradingApi.PlaceSimpleOrder(
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        simpleTradeForm,
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `TradingApi.PlaceSimpleOrder``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `PlaceSimpleOrder`: SimpleTradeResponse
    fmt.Fprintf(os.Stdout, "Response from `TradingApi.PlaceSimpleOrder`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `SimpleTradeResponse.PlaceSimpleOrder.BrokerageOrderId`: %v\n", resp.BrokerageOrderId)
    fmt.Fprintf(os.Stdout, "Response from `SimpleTradeResponse.PlaceSimpleOrder.Order`: %v\n", *resp.Order)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## PreviewCryptoOrder

Preview crypto order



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

    instrument := *snaptrade.NewCryptoTradingInstrument()
    
    cryptoOrderForm := *snaptrade.NewCryptoOrderForm(
        instrument,
        null,
        "null",
        "null",
        "123.45",
    )
    cryptoOrderForm.SetLimitPrice("123.45")
    cryptoOrderForm.SetStopPrice("123.45")
    cryptoOrderForm.SetPostOnly(false)
    cryptoOrderForm.SetExpirationDate(2024-01-01T00:00Z)
    
    request := client.TradingApi.PreviewCryptoOrder(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
        cryptoOrderForm,
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `TradingApi.PreviewCryptoOrder``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `PreviewCryptoOrder`: CryptoOrderPreview
    fmt.Fprintf(os.Stdout, "Response from `TradingApi.PreviewCryptoOrder`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `CryptoOrderPreview.PreviewCryptoOrder.EstimatedFee`: %v\n", *resp.EstimatedFee)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## ReplaceOrder

Replace order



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

    
    manualTradeReplaceForm := *snaptrade.NewManualTradeReplaceForm(
        "66a033fa-da74-4fcf-b527-feefdec9257e",
        null,
        null,
        null,
    )
    manualTradeReplaceForm.SetPrice(31.33)
    manualTradeReplaceForm.SetSymbol("AAPL")
    manualTradeReplaceForm.SetStop(31.33)
    manualTradeReplaceForm.SetUnits(10.5)
    
    request := client.TradingApi.ReplaceOrder(
        "2bcd7cc3-e922-4976-bce1-9858296801c3",
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        manualTradeReplaceForm,
    )
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `TradingApi.ReplaceOrder``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `ReplaceOrder`: AccountOrderRecord
    fmt.Fprintf(os.Stdout, "Response from `TradingApi.ReplaceOrder`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.BrokerageOrderId`: %v\n", *resp.BrokerageOrderId)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.BrokerageGroupOrderId`: %v\n", *resp.BrokerageGroupOrderId)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.OrderRole`: %v\n", *resp.OrderRole)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.Status`: %v\n", *resp.Status)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.UniversalSymbol`: %v\n", *resp.UniversalSymbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.OptionSymbol`: %v\n", *resp.OptionSymbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.QuoteUniversalSymbol`: %v\n", *resp.QuoteUniversalSymbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.QuoteCurrency`: %v\n", *resp.QuoteCurrency)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.Action`: %v\n", *resp.Action)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.TotalQuantity`: %v\n", *resp.TotalQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.OpenQuantity`: %v\n", *resp.OpenQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.CanceledQuantity`: %v\n", *resp.CanceledQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.FilledQuantity`: %v\n", *resp.FilledQuantity)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.ExecutionPrice`: %v\n", *resp.ExecutionPrice)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.LimitPrice`: %v\n", *resp.LimitPrice)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.StopPrice`: %v\n", *resp.StopPrice)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.TrailingStop`: %v\n", *resp.TrailingStop)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.OrderType`: %v\n", *resp.OrderType)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.TimeInForce`: %v\n", *resp.TimeInForce)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.TimePlaced`: %v\n", *resp.TimePlaced)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.TimeUpdated`: %v\n", *resp.TimeUpdated)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.TimeExecuted`: %v\n", *resp.TimeExecuted)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.ExpiryDate`: %v\n", *resp.ExpiryDate)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.Symbol`: %v\n", *resp.Symbol)
    fmt.Fprintf(os.Stdout, "Response from `AccountOrderRecord.ReplaceOrder.ChildBrokerageOrderIds`: %v\n", *resp.ChildBrokerageOrderIds)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)


## SearchCryptocurrencyPairInstruments

Get crypto pairs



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

    request := client.TradingApi.SearchCryptocurrencyPairInstruments(
        ""snaptrade-user-123"",
        ""adf2aa34-8219-40f7-a6b3-60156985cc61"",
        "917c8734-8470-4a3e-a18f-57c3f2ee6631",
    )
    request.Base(""BTC"")
    request.Quote(""USD"")
    
    resp, httpRes, err := request.Execute()

    if err != nil {
        fmt.Fprintf(os.Stderr, "Error when calling `TradingApi.SearchCryptocurrencyPairInstruments``: %v\n", err)
        fmt.Fprintf(os.Stderr, "Full HTTP response: %v\n", httpRes)
    }
    // response from `SearchCryptocurrencyPairInstruments`: TradingSearchCryptocurrencyPairInstruments200Response
    fmt.Fprintf(os.Stdout, "Response from `TradingApi.SearchCryptocurrencyPairInstruments`: %v\n", resp)
    fmt.Fprintf(os.Stdout, "Response from `TradingSearchCryptocurrencyPairInstruments200Response.SearchCryptocurrencyPairInstruments.Items`: %v\n", resp.Items)
}
```

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints)
[[Back to Model list]](../README.md#documentation-for-models)
[[Back to README]](../README.md)

