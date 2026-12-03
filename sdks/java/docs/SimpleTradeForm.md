

# SimpleTradeForm


## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**orderType** | [**OrderTypeEnum**](#OrderTypeEnum) |  |  |
|**timeInForce** | [**TimeInForceEnum**](#TimeInForceEnum) | Order duration, subject to brokerage and execution-path support. gtd requires expiry_date and a non-market single-leg equity/option order. Existing single-leg option routing does not support ioc. Futures and multi-leg orders do not support gtd through this endpoint. Webull US futures only support day and gtc. TradeStation futures and futures options accept day, gtc, ioc, and fok, subject to the contract and route&#39;s supported combinations. |  |
|**legs** | [**List&lt;SimpleTradeLeg&gt;**](SimpleTradeLeg.md) | Legs of one brokerage order. Use equity/option legs or future/future_option legs, without mixing the two families. Brokerage strategy and leg-count limits apply. |  |
|**limitPrice** | [**BigDecimal**](BigDecimal.md) | Required for limit and stop_limit orders, except that multi-leg price_effect even implies zero. Must be omitted or null for market and stop orders. For multi-leg orders this is the net strategy price. Negative prices are accepted only for futures-family orders, subject to brokerage support. |  [optional] |
|**stopPrice** | [**BigDecimal**](BigDecimal.md) | Required for stop and stop_limit orders. Must be omitted or null for market and limit orders. Must be positive for equity/option orders; futures-family trigger prices are subject to brokerage support. |  [optional] |
|**priceEffect** | [**PriceEffectEnum**](#PriceEffectEnum) | Only applicable to multi-leg limit and stop_limit orders. Requirements and supported values depend on the brokerage; tastytrade requires credit or debit. even implies a zero limit_price, which may be omitted and must be zero if supplied. Single-leg price effects are derived from the action. |  [optional] |
|**clientOrderId** | [**UUID**](UUID.md) | Caller-supplied canonical 36-character UUID. Required for Wealthsimple multi-leg placement and optional for other orders. SnapTrade rejects reuse by the same user for Wealthsimple multi-leg placement and OAuth requests. Otherwise, forwarding and duplicate prevention depend on the endpoint and brokerage. Refer to the request schema and per-brokerage documentation for behavior on duplicate submission. |  [optional] |
|**expiryDate** | **OffsetDateTime** | ISO 8601 expiry timestamp, required for gtd and invalid with other durations. A missing timezone is treated as UTC. Availability depends on the brokerage. TradeStation accepts it for extended-session equity orders. |  [optional] |
|**notionalValue** | [**BigDecimal**](BigDecimal.md) | Positive order value, supported only for a single-equity market order on eligible brokerages and partners. Mutually exclusive with leg units. Omit or set units to null when supplied. |  [optional] |
|**tradingSession** | [**TradingSessionEnum**](#TradingSessionEnum) | For eligible US equities, extended selects the brokerage session active when the order is submitted, including overnight where supported. Order eligibility, lifetime and handling outside an active session depend on the brokerage. Extended requires extended-hours enablement. Futures and multi-leg orders only accept regular. |  [optional] |



## Enum: OrderTypeEnum

| Name | Value |
|---- | -----|
| LIMIT | &quot;limit&quot; |
| MARKET | &quot;market&quot; |
| STOP | &quot;stop&quot; |
| STOP_LIMIT | &quot;stop_limit&quot; |



## Enum: TimeInForceEnum

| Name | Value |
|---- | -----|
| DAY | &quot;day&quot; |
| GTC | &quot;gtc&quot; |
| GTD | &quot;gtd&quot; |
| FOK | &quot;fok&quot; |
| IOC | &quot;ioc&quot; |



## Enum: PriceEffectEnum

| Name | Value |
|---- | -----|
| CREDIT | &quot;credit&quot; |
| DEBIT | &quot;debit&quot; |
| EVEN | &quot;even&quot; |



## Enum: TradingSessionEnum

| Name | Value |
|---- | -----|
| REGULAR | &quot;regular&quot; |
| EXTENDED | &quot;extended&quot; |



