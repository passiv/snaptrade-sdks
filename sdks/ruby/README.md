<div align="left">

[![Visit SnapTrade](./header.png)](https://snaptrade.com)

# [SnapTrade](https://snaptrade.com)<a id="snaptrade"></a>

Connect brokerage accounts to your app for live positions and trading.

## Rate limiting<a id="rate-limiting"></a>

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


[![npm](https://img.shields.io/badge/gem-v3.0.72-blue)](https://rubygems.org/gems/snaptrade/versions/3.0.72)
[![More Info](https://img.shields.io/badge/More%20Info-Click%20Here-orange)](https://snaptrade.com/)

</div>

## Table of Contents<a id="table-of-contents"></a>

<!-- toc -->

- [Installation](#installation)
- [Getting Started](#getting-started)
- [Raw HTTP Response](#raw-http-response)
- [Reference](#reference)
  * [`snaptrade.account_information.get_account_activities`](#snaptradeaccount_informationget_account_activities)
  * [`snaptrade.account_information.get_account_balance_history`](#snaptradeaccount_informationget_account_balance_history)
  * [`snaptrade.account_information.get_account_balances_v2`](#snaptradeaccount_informationget_account_balances_v2)
  * [`snaptrade.account_information.get_account_details`](#snaptradeaccount_informationget_account_details)
  * [`snaptrade.account_information.get_account_order`](#snaptradeaccount_informationget_account_order)
  * [`snaptrade.account_information.get_account_transactions`](#snaptradeaccount_informationget_account_transactions)
  * [`snaptrade.account_information.get_all_account_orders`](#snaptradeaccount_informationget_all_account_orders)
  * [`snaptrade.account_information.get_all_account_positions`](#snaptradeaccount_informationget_all_account_positions)
  * [`snaptrade.account_information.get_all_account_recent_orders`](#snaptradeaccount_informationget_all_account_recent_orders)
  * [`snaptrade.account_information.get_user_account_balance`](#snaptradeaccount_informationget_user_account_balance)
  * [`snaptrade.account_information.get_user_account_details`](#snaptradeaccount_informationget_user_account_details)
  * [`snaptrade.account_information.get_user_account_order_detail`](#snaptradeaccount_informationget_user_account_order_detail)
  * [`snaptrade.account_information.get_user_account_orders`](#snaptradeaccount_informationget_user_account_orders)
  * [`snaptrade.account_information.get_user_account_recent_orders`](#snaptradeaccount_informationget_user_account_recent_orders)
  * [`snaptrade.account_information.get_user_account_return_rates`](#snaptradeaccount_informationget_user_account_return_rates)
  * [`snaptrade.account_information.get_user_holdings`](#snaptradeaccount_informationget_user_holdings)
  * [`snaptrade.account_information.list_all_user_accounts`](#snaptradeaccount_informationlist_all_user_accounts)
  * [`snaptrade.account_information.list_user_accounts`](#snaptradeaccount_informationlist_user_accounts)
  * [`snaptrade.account_information.update_user_account`](#snaptradeaccount_informationupdate_user_account)
  * [`snaptrade.api_status.check`](#snaptradeapi_statuscheck)
  * [`snaptrade.authentication.delete_snap_trade_user`](#snaptradeauthenticationdelete_snap_trade_user)
  * [`snaptrade.authentication.list_snap_trade_users`](#snaptradeauthenticationlist_snap_trade_users)
  * [`snaptrade.authentication.login_snap_trade_user`](#snaptradeauthenticationlogin_snap_trade_user)
  * [`snaptrade.authentication.register_snap_trade_user`](#snaptradeauthenticationregister_snap_trade_user)
  * [`snaptrade.authentication.reset_snap_trade_user_secret`](#snaptradeauthenticationreset_snap_trade_user_secret)
  * [`snaptrade.connections.delete_connection`](#snaptradeconnectionsdelete_connection)
  * [`snaptrade.connections.detail_brokerage_authorization`](#snaptradeconnectionsdetail_brokerage_authorization)
  * [`snaptrade.connections.disable_brokerage_authorization`](#snaptradeconnectionsdisable_brokerage_authorization)
  * [`snaptrade.connections.list_brokerage_authorization_accounts`](#snaptradeconnectionslist_brokerage_authorization_accounts)
  * [`snaptrade.connections.list_brokerage_authorizations`](#snaptradeconnectionslist_brokerage_authorizations)
  * [`snaptrade.connections.list_connection_accounts`](#snaptradeconnectionslist_connection_accounts)
  * [`snaptrade.connections.refresh_brokerage_authorization`](#snaptradeconnectionsrefresh_brokerage_authorization)
  * [`snaptrade.connections.return_rates`](#snaptradeconnectionsreturn_rates)
  * [`snaptrade.connections.sync_brokerage_authorization_transactions`](#snaptradeconnectionssync_brokerage_authorization_transactions)
  * [`snaptrade.experimental_endpoints.add_subscription`](#snaptradeexperimental_endpointsadd_subscription)
  * [`snaptrade.experimental_endpoints.cancel_subscription`](#snaptradeexperimental_endpointscancel_subscription)
  * [`snaptrade.experimental_endpoints.get_user_account_order_detail_v2`](#snaptradeexperimental_endpointsget_user_account_order_detail_v2)
  * [`snaptrade.experimental_endpoints.get_user_account_orders_v2`](#snaptradeexperimental_endpointsget_user_account_orders_v2)
  * [`snaptrade.experimental_endpoints.get_user_account_recent_orders_v2`](#snaptradeexperimental_endpointsget_user_account_recent_orders_v2)
  * [`snaptrade.experimental_endpoints.list_subscriptions`](#snaptradeexperimental_endpointslist_subscriptions)
  * [`snaptrade.management.get_stats`](#snaptrademanagementget_stats)
  * [`snaptrade.management.get_stats_legacy`](#snaptrademanagementget_stats_legacy)
  * [`snaptrade.reference_data.get_partner_info`](#snaptradereference_dataget_partner_info)
  * [`snaptrade.reference_data.get_stock_exchanges`](#snaptradereference_dataget_stock_exchanges)
  * [`snaptrade.reference_data.get_symbols`](#snaptradereference_dataget_symbols)
  * [`snaptrade.reference_data.get_symbols_by_ticker`](#snaptradereference_dataget_symbols_by_ticker)
  * [`snaptrade.reference_data.list_all_brokerage_authorization_type`](#snaptradereference_datalist_all_brokerage_authorization_type)
  * [`snaptrade.reference_data.list_all_brokerage_instruments`](#snaptradereference_datalist_all_brokerage_instruments)
  * [`snaptrade.reference_data.list_all_brokerages`](#snaptradereference_datalist_all_brokerages)
  * [`snaptrade.reference_data.list_institutions`](#snaptradereference_datalist_institutions)
  * [`snaptrade.reference_data.symbol_search_user_account`](#snaptradereference_datasymbol_search_user_account)
  * [`snaptrade.trading.cancel_order`](#snaptradetradingcancel_order)
  * [`snaptrade.trading.get_cryptocurrency_pair_quote`](#snaptradetradingget_cryptocurrency_pair_quote)
  * [`snaptrade.trading.get_option_impact`](#snaptradetradingget_option_impact)
  * [`snaptrade.trading.get_order_impact`](#snaptradetradingget_order_impact)
  * [`snaptrade.trading.get_user_account_option_quotes`](#snaptradetradingget_user_account_option_quotes)
  * [`snaptrade.trading.get_user_account_quotes`](#snaptradetradingget_user_account_quotes)
  * [`snaptrade.trading.place_complex_order`](#snaptradetradingplace_complex_order)
  * [`snaptrade.trading.place_crypto_order`](#snaptradetradingplace_crypto_order)
  * [`snaptrade.trading.place_force_order`](#snaptradetradingplace_force_order)
  * [`snaptrade.trading.place_mleg_order`](#snaptradetradingplace_mleg_order)
  * [`snaptrade.trading.place_order`](#snaptradetradingplace_order)
  * [`snaptrade.trading.place_simple_order`](#snaptradetradingplace_simple_order)
  * [`snaptrade.trading.preview_crypto_order`](#snaptradetradingpreview_crypto_order)
  * [`snaptrade.trading.replace_order`](#snaptradetradingreplace_order)
  * [`snaptrade.trading.search_cryptocurrency_pair_instruments`](#snaptradetradingsearch_cryptocurrency_pair_instruments)

<!-- tocstop -->

## Installation<a id="installation"></a>

Add to Gemfile:

```ruby
gem 'snaptrade', '~> 3.0.72'
```

## Getting Started<a id="getting-started"></a>

```ruby
require 'snaptrade'

configuration = SnapTrade::Configuration.new
configuration.client_id = ENV["SNAPTRADE_CLIENT_ID"]
configuration.consumer_key = ENV["SNAPTRADE_CONSUMER_KEY"]
snaptrade = SnapTrade::Client.new(configuration)
result = snaptrade.account_information.get_account_activities(
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  start_date: "2022-01-24",
  end_date: "2022-01-24",
  offset: 0,
  limit: 1,
  type: "BUY,SELL,DIVIDEND",
)
p result
```

## Raw HTTP Response<a id="raw-http-response"></a>

To access the raw HTTP response, suffix any method with `_with_http_info`.

```ruby
result = snaptrade.account_information.get_account_activities_with_http_info(
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  start_date: "2022-01-24",
  end_date: "2022-01-24",
  offset: 0,
  limit: 1,
  type: "BUY,SELL,DIVIDEND",
)
p result[0] # [PaginatedUniversalActivity] Deserialized data
p.result[1] # [Integer] HTTP status code
p.result[2] # [Hash] HTTP headers
p.result[3] # [Faraday::Response] Raw HTTP response
```

## Reference<a id="reference"></a>


### `snaptrade.account_information.get_account_activities`<a id="snaptradeaccount_informationget_account_activities"></a>
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

**Deprecated.** Use the [list account transactions](/reference/Account%20Information/AccountInformation_getAccountTransactions) endpoint instead. This endpoint currently has no planned sunset.

The `Deprecation: @1781222400` header (June 12, 2026) applies only to the legacy `/api/v1` path prefix. The canonical path for account activities is `/accounts/{accountId}/activities`.

Returns all historical transactions for the specified account.

This endpoint is paginated with a default page size of 1000. The endpoint will return a maximum of 1000 transactions per request. See the query parameters for pagination options.

Transaction are returned in reverse chronological order, using the `trade_date` field.

This endpoint returns Daily data. Daily data is cached and refreshed once a day. Exact refresh timing may vary by brokerage.

If the connection has become disabled, it can no longer access the latest data from the brokerage, but will continue to return the last available cached state. Please see [this guide](/docs/fix-broken-connections) on how to fix a disabled connection.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.get_account_activities(
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  start_date: "2022-01-24",
  end_date: "2022-01-24",
  offset: 0,
  limit: 1,
  type: "BUY,SELL,DIVIDEND",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### account_id: `String`<a id="account_id-string"></a>
##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### start_date: `Date`<a id="start_date-date"></a>
The start date (inclusive) of the transaction history to retrieve. If not
provided, the default is the first transaction known to SnapTrade based on
`trade_date`.

##### end_date: `Date`<a id="end_date-date"></a>
The end date (inclusive) of the transaction history to retrieve. If not
provided, the default is the last transaction known to SnapTrade based on
`trade_date`.

##### offset: `Integer`<a id="offset-integer"></a>
An integer that specifies the starting point of the paginated results. Default
is 0.

##### limit: `Integer`<a id="limit-integer"></a>
An integer that specifies the maximum number of transactions to return. Default
of 1000.

##### type: `String`<a id="type-string"></a>
Optional comma separated list of transaction types to filter by. SnapTrade does
a best effort to categorize brokerage transaction types into a common set of
values. Here are some of the most popular values: - `BUY` - Asset bought. -
`SELL` - Asset sold. - `DIVIDEND` - Dividend payout. - `SUBSTITUTE_DIVIDEND` -
Payment in lieu of a dividend. - `CAPITAL_GAINS_LONG` - Long-term capital-gain
distribution. - `CAPITAL_GAINS_SHORT` - Short-term capital-gain distribution. -
`CONTRIBUTION` - Cash contribution. - `WITHDRAWAL` - Cash withdrawal. - `REI` -
Dividend reinvestment. - `STOCK_DIVIDEND` - A type of dividend where a company
distributes shares instead of cash - `INTEREST` - Interest deposited into the
account. - `FEE` - Fee withdrawn from the account. - `TAX` - A tax related fee.
- `OPTIONEXPIRATION` - Option expiration event. - `OPTIONASSIGNMENT` - Option
assignment event. - `OPTIONEXERCISE` - Option exercise event. - `TRANSFER` -
Transfer of assets from one account to another. - `SPLIT` - A stock share split.

#### 🔄 Return<a id="🔄-return"></a>

[PaginatedUniversalActivity](./lib/snaptrade/models/paginated_universal_activity.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/activities` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.account_information.get_account_balance_history`<a id="snaptradeaccount_informationget_account_balance_history"></a>

An experimental endpoint that returns estimated historical total account value for the specified account. Total account value is the sum of the market value of all positions and cash in the account at a given time. This endpoint is experimental, disabled by default, and has a maximum lookback of 1 year. Because the data is dynamically generated, we recommend replacing your dataset with each request as opposed to combining data from multiple requests. Enable this feature for free in the [Add-on page of the Customer Dashboard](https://dashboard.snaptrade.com/add-ons)

The data may contain gaps and is best used for charting account value trends. It should not be relied on as a complete or exact record of historical account values.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.get_account_balance_history(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[AccountValueHistoryResponse](./lib/snaptrade/models/account_value_history_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/balanceHistory` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.account_information.get_account_balances_v2`<a id="snaptradeaccount_informationget_account_balances_v2"></a>

Returns the account's balances in a single snapshot: total net value, cash per currency, buying power, and margin details for margin accounts. Every field is always present and is `null` when the institution doesn't report it.

**Beta:** this endpoint is only available for partners it has been enabled for. Please contact the SnapTrade team to enable it. The response schema may change.

Check your API key on the [Customer Dashboard billing page](https://dashboard.snaptrade.com/settings/billing) to see if you have real-time data access:
  - If you do, this endpoint returns real-time data.
  - If you don't, Daily data is cached and refreshed once a day. Exact refresh timing may vary by institution. If you need real-time, use the [manual refresh](/reference/Connections/Connections_refreshBrokerageAuthorization) endpoint.

`data_freshness.as_of` is the time the returned data was fetched from the institution.

If the connection has become disabled, it can no longer access the latest data from the institution, but will continue to return the last available cached state. Please see [this guide](/docs/fix-broken-connections) on how to fix a disabled connection.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.get_account_balances_v2(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[AccountBalancesV2Response](./lib/snaptrade/models/account_balances_v2_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/balances/v2` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.account_information.get_account_details`<a id="snaptradeaccount_informationget_account_details"></a>

Returns the specified account for the authenticated user. The account can be an investment, deposit, line of credit, annuity, or mortgage account. Use the `kind` discriminator to determine the schema for the account.

On Pay as you Go / Real-time, this endpoint refreshes the account's opening date and total net value (`net_value`) live from the institution on each call, along with funding date for `investment` accounts.

On Pay as you Go / Daily, this endpoint returns Daily data. Daily data is cached and refreshed once a day. Exact refresh timing may vary by institution. To force a refresh, use the [manual refresh endpoint](/reference/Connections/Connections_refreshBrokerageAuthorization).

Check your API key on the [Customer Dashboard billing page](https://dashboard.snaptrade.com/settings/billing) to see whether your plan includes real-time data.

If the connection has become disabled, it can no longer access the latest data from the institution, but will continue to return the last available cached state. Please see [this guide](/docs/fix-broken-connections) on how to fix a disabled connection.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.get_account_details(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[ConnectionAccount](./lib/snaptrade/models/connection_account.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/details` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.account_information.get_account_order`<a id="snaptradeaccount_informationget_account_order"></a>

Returns the detail of a single order, identified by the brokerage order ID in the path, in the same `kind`-discriminated format as `/accounts/{accountId}/orders/all`.

The order carries a `legs` list with at least one leg; switch on `legs[].instrument.kind` and `order_type.kind` to know which fields are present. Multi-leg orders are a single order with multiple legs.

This endpoint is always realtime and does not rely on cached data, except that an order in a terminal state (executed, canceled, rejected, failed, expired, replaced) may be served from a short-lived cache since it can no longer change.

This endpoint only returns orders placed through SnapTrade. In other words, orders placed outside of the SnapTrade network are not returned by this endpoint.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.get_account_order(
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  brokerage_order_id: "66a033fa-da74-4fcf-b527-feefdec9257e",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### account_id: `String`<a id="account_id-string"></a>
##### brokerage_order_id: `String`<a id="brokerage_order_id-string"></a>
##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[AccountOrder](./lib/snaptrade/models/account_order.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/orders/{brokerageOrderId}` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.account_information.get_account_transactions`<a id="snaptradeaccount_informationget_account_transactions"></a>

This endpoint replaces the deprecated [list account activities](/reference/Account%20Information/AccountInformation_getAccountActivities) endpoint.

Returns the account's cached transaction history, most recent date first. Transactions with the same timestamp are ordered by descending internal activity ID.

History refreshes daily. Timing and available history depend on the brokerage. A disabled connection continues to return its last cached history.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.get_account_transactions(
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  start_date: "2022-01-24",
  end_date: "2022-01-24",
  type: "BUY,DIVIDEND",
  offset: 0,
  limit: 1000,
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### account_id: `String`<a id="account_id-string"></a>
##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### start_date: `Date`<a id="start_date-date"></a>
First date to include (UTC). Defaults to the earliest available transaction.

##### end_date: `Date`<a id="end_date-date"></a>
Last date to include (UTC). Defaults to the latest available transaction.

##### type: `String`<a id="type-string"></a>
Optional comma separated list of transaction types to filter by. BUY and SELL
each include their corresponding opening and closing option trades. SnapTrade
does a best effort to categorize brokerage transaction types into a common set
of values. Here are some of the most popular values: - `BUY` - Asset bought. -
`SELL` - Asset sold. - `BUY_TO_OPEN` - Option bought to open a long position. -
`BUY_TO_CLOSE` - Option bought to close a short position. - `SELL_TO_OPEN` -
Option sold to open a short position. - `SELL_TO_CLOSE` - Option sold to close a
long position. - `DIVIDEND` - Dividend payout. - `SUBSTITUTE_DIVIDEND` - Payment
in lieu of a dividend. - `CAPITAL_GAINS_LONG` - Long-term capital-gain
distribution. - `CAPITAL_GAINS_SHORT` - Short-term capital-gain distribution. -
`CONTRIBUTION` - Cash contribution. - `WITHDRAWAL` - Cash withdrawal. - `REI` -
Dividend reinvestment. - `STOCK_DIVIDEND` - A type of dividend where a company
distributes shares instead of cash - `INTEREST` - Interest deposited into the
account. - `FEE` - Fee withdrawn from the account. - `TAX` - A tax related fee.
- `OPTIONEXPIRATION` - Option expiration event. - `OPTIONASSIGNMENT` - Option
assignment event. - `OPTIONEXERCISE` - Option exercise event. - `TRANSFER` -
Transfer of assets from one account to another. - `SPLIT` - A stock share split.

##### offset: `Integer`<a id="offset-integer"></a>
An integer that specifies the starting point of the paginated results. Default
is 0.

##### limit: `Integer`<a id="limit-integer"></a>
An integer that specifies the maximum number of transactions to return. Default
of 1000.

#### 🔄 Return<a id="🔄-return"></a>

[AccountTransactionsResponse](./lib/snaptrade/models/account_transactions_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/transactions` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.account_information.get_all_account_orders`<a id="snaptradeaccount_informationget_all_account_orders"></a>

Returns a list of recent orders in the specified account, in the same `kind`-discriminated format as `/accounts/{accountId}/positions/all`.

Every order carries a `legs` list with at least one leg. Each leg's `instrument` uses the same `Instrument` union as positions; switch on `instrument.kind` to know which fields are present. Multi-leg orders (spreads, strangles, covered calls) are a single order with multiple legs. Orders that belong to a complex order group (OCO, OTO, OTOCO) share a `group.id`.

`order_type` is an object discriminated by `kind`. Each kind declares the price fields it requires (`limit_price` on `limit`, `stop_price` on `stop`, both on `stop_limit`, `trail` on `trailing_stop`), so a consumer never has to null-check a price that cannot exist for that kind. When the brokerage reports an order type we cannot normalize, `kind` is `other` and the brokerage's own label is in `raw_type`.

If the connection has become disabled, it can no longer access the latest data from the brokerage, but will continue to return the last available cached state. Please see [this guide](/docs/fix-broken-connections) on how to fix a disabled connection.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.get_all_account_orders(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  state: "all",
  days: 30,
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
##### state: `String`<a id="state-string"></a>
defaults to \"all\"

##### days: `Integer`<a id="days-integer"></a>
Number of days in the past to fetch the most recent orders. Defaults to the last
30 days if no value is passed in. Values greater than 90 will be capped at 90.

#### 🔄 Return<a id="🔄-return"></a>

[AllAccountOrdersResponse](./lib/snaptrade/models/all_account_orders_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/orders/all` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.account_information.get_all_account_positions`<a id="snaptradeaccount_informationget_all_account_positions"></a>

Returns a list of all positions in the specified account.

The `results` list can contain multiple instrument types in the same response, including stocks, preferred stocks, ADRs, ETFs, mutual funds, closed-end funds, bonds, crypto, futures, option positions, future option positions, CFD positions, and tokenized asset positions. Use the `instrument.kind` discriminator to determine the schema for each position's `instrument`.

**Beta:** future option positions (`instrument.kind: future_option`) are in beta. They are currently returned only for tastytrade and Interactive Brokers connections, and only for partners they have been enabled for — please contact the SnapTrade team to enable them. The `FutureOptionInstrument` schema may change.

Positions counted in account cash balance or buying power include `cash_equivalent: true`. Security positions (`stock`, `preferred_stock`, `adr`, `etf`, `mutualfund`, `cef`, `crypto`, `bond`, and `other`) may include `tax_lots` when tax lot data is enabled for the account; derivative, CFD, tokenized asset, and cash positions never do. To see which institutions support tax lot data, please see our [supported institutions doc](https://support.snaptrade.com/brokerages).

If the connection has become disabled, it can no longer access the latest data from the brokerage, but will continue to return the last available cached state. Please see [this guide](/docs/fix-broken-connections) on how to fix a disabled connection.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.get_all_account_positions(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[AllAccountPositionsResponse](./lib/snaptrade/models/all_account_positions_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/positions/all` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.account_information.get_all_account_recent_orders`<a id="snaptradeaccount_informationget_all_account_recent_orders"></a>

A lightweight endpoint that returns the latest page of orders placed in the last 24 hours in the specified account, in the same `kind`-discriminated format as `/accounts/{accountId}/orders/all`. For most brokerages, the default page size is 100 meaning the endpoint will return a max of 100 orders.
This endpoint is realtime and can be used to quickly check if account state has recently changed due to an execution, or check status of recently placed orders.
Differs from `/accounts/{accountId}/orders/all` in that it is always realtime, and only checks the last 24 hours as opposed to the last 30 days.
By default only returns executed orders, but that can be changed by setting *only_executed* to false.

Every order carries a `legs` list with at least one leg; switch on `legs[].instrument.kind` and `order_type.kind` to know which fields are present. `data_freshness.as_of` is the time of this live request.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.get_all_account_recent_orders(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  only_executed: true,
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
##### only_executed: `Boolean`<a id="only_executed-boolean"></a>
Defaults to true. Indicates if request should fetch only executed orders. Set to
false to retrieve non executed orders as well

#### 🔄 Return<a id="🔄-return"></a>

[AllAccountOrdersResponse](./lib/snaptrade/models/all_account_orders_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/orders/recent` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.account_information.get_user_account_balance`<a id="snaptradeaccount_informationget_user_account_balance"></a>

Returns a list of balances for the account. Each element of the list has a distinct currency. Some brokerages like Questrade [allows holding multiple currencies in the same account](https://www.questrade.com/learning/questrade-basics/balances-and-reports/understanding-your-account-balances).

Check your API key on the [Customer Dashboard billing page](https://dashboard.snaptrade.com/settings/billing) to see if you have real-time data access:
  - If you do, this endpoint returns real-time data.
  - If you don't, Daily data is cached and refreshed once a day. Exact refresh timing may vary by brokerage. If you need real-time, use the [manual refresh](/reference/Connections/Connections_refreshBrokerageAuthorization) endpoint.

If the connection has become disabled, it can no longer access the latest data from the brokerage, but will continue to return the last available cached state. Please see [this guide](/docs/fix-broken-connections) on how to fix a disabled connection.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.get_user_account_balance(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[Balance](./lib/snaptrade/models/balance.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/balances` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.account_information.get_user_account_details`<a id="snaptradeaccount_informationget_user_account_details"></a>
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

**Deprecated.** Use the [get account details](/reference/Account%20Information/AccountInformation_getAccountDetails) endpoint instead, which supports all account types, including investment, deposit, line of credit, annuity, and mortgage accounts.

This endpoint will return HTTP 410 Gone for all customers that sign up after December 1, 2026.

Returns account detail known to SnapTrade for the specified account.

Check your API key on the [Customer Dashboard billing page](https://dashboard.snaptrade.com/settings/billing) to see if you have real-time data access:
  - If you do, this endpoint returns real-time data.
  - If you don't, Daily data is cached and refreshed once a day. Exact refresh timing may vary by brokerage. If you need real-time, use the [manual refresh](/reference/Connections/Connections_refreshBrokerageAuthorization) endpoint.

If the connection has become disabled, it can no longer access the latest data from the brokerage, but will continue to return the last available cached state. Please see [this guide](/docs/fix-broken-connections) on how to fix a disabled connection.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.get_user_account_details(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[Account](./lib/snaptrade/models/account.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.account_information.get_user_account_order_detail`<a id="snaptradeaccount_informationget_user_account_order_detail"></a>
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

**Deprecated.** Use the [get account order detail](/reference/Account%20Information/AccountInformation_getAccountOrder) endpoint instead.

Returns the detail of a single order using the external order ID provided in the request body.

This endpoint only works for single-leg orders at this time. Support for multi-leg orders will be added in the future.

This endpoint is always realtime and does not rely on cached data.

This endpoint only returns orders placed through SnapTrade. In other words, orders placed outside of the SnapTrade network are not returned by this endpoint.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.get_user_account_order_detail(
  brokerage_order_id: "66a033fa-da74-4fcf-b527-feefdec9257e",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### brokerage_order_id: `String`<a id="brokerage_order_id-string"></a>
Order ID returned by brokerage. This is the unique identifier for the order in
the brokerage system.

##### account_id: `String`<a id="account_id-string"></a>
##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[AccountOrderRecord](./lib/snaptrade/models/account_order_record.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/orders/details` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.account_information.get_user_account_orders`<a id="snaptradeaccount_informationget_user_account_orders"></a>
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

**Deprecated.** Use the [list all account orders](/reference/Account%20Information/AccountInformation_getAllAccountOrders) endpoint instead.

Returns a list of recent orders in the specified account.

Check your API key on the [Customer Dashboard billing page](https://dashboard.snaptrade.com/settings/billing) to see if you have real-time data access:
  - If you do, this endpoint returns real-time data.
  - If you don't, Daily data is cached and refreshed once a day. Exact refresh timing may vary by brokerage. If you need real-time, use the [manual refresh](/reference/Connections/Connections_refreshBrokerageAuthorization) endpoint.

If the connection has become disabled, it can no longer access the latest data from the brokerage, but will continue to return the last available cached state. Please see [this guide](/docs/fix-broken-connections) on how to fix a disabled connection.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.get_user_account_orders(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  state: "all",
  days: 30,
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
##### state: `String`<a id="state-string"></a>
defaults to \"all\"

##### days: `Integer`<a id="days-integer"></a>
Number of days in the past to fetch the most recent orders. Defaults to the last
30 days if no value is passed in. Values greater than 90 will be capped at 90.

#### 🔄 Return<a id="🔄-return"></a>

[AccountOrderRecord](./lib/snaptrade/models/account_order_record.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/orders` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.account_information.get_user_account_recent_orders`<a id="snaptradeaccount_informationget_user_account_recent_orders"></a>
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

**Deprecated.** Use the [list all account recent orders](/reference/Account%20Information/AccountInformation_getAllAccountRecentOrders) endpoint instead.

A lightweight endpoint that returns the latest page of orders placed in the last 24 hours in the specified account. For most brokerages, the default page size is 100 meaning the endpoint will return a max of 100 orders.
This endpoint is realtime and can be used to quickly check if account state has recently changed due to an execution, or check status of recently placed orders
Differs from /orders in that it is always realtime, and only checks the last 24 hours
By default only returns executed orders, but that can be changed by setting *only_executed* to false


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.get_user_account_recent_orders(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  only_executed: true,
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
##### only_executed: `Boolean`<a id="only_executed-boolean"></a>
Defaults to true. Indicates if request should fetch only executed orders. Set to
false to retrieve non executed orders as well

#### 🔄 Return<a id="🔄-return"></a>

[RecentOrdersResponse](./lib/snaptrade/models/recent_orders_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/recentOrders` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.account_information.get_user_account_return_rates`<a id="snaptradeaccount_informationget_user_account_return_rates"></a>

DEPRECATED. Returns a list of rate of return percents for a given account.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.get_user_account_return_rates(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  timeframes: "ALL,1Y",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
##### timeframes: `String`<a id="timeframes-string"></a>
Optional comma separated list of rate-of-return timeframes to return. Supported
values are `ALL`, `1Y`, `YTD`, `1M`, `1W`, and `1D`. If omitted, SnapTrade
returns all six supported timeframes.

#### 🔄 Return<a id="🔄-return"></a>

[RateOfReturnResponse](./lib/snaptrade/models/rate_of_return_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/returnRates` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.account_information.get_user_holdings`<a id="snaptradeaccount_informationget_user_holdings"></a>
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

**Deprecated.** Use the finer-grained account data endpoints instead: [balances](/reference/Account%20Information/AccountInformation_getUserAccountBalance), [positions](/reference/Account%20Information/AccountInformation_getAllAccountPositions), and [orders](/reference/Account%20Information/AccountInformation_getAllAccountOrders).

This endpoint will return HTTP 410 Gone for all customers that sign up after May 11, 2026.

Returns a list of balances, positions, and recent orders for the specified account.

Check your API key on the [Customer Dashboard billing page](https://dashboard.snaptrade.com/settings/billing) to see if you have real-time data access:
  - If you do, this endpoint returns real-time data.
  - If you don't, Daily data is cached and refreshed once a day. Exact refresh timing may vary by brokerage. If you need real-time, use the [manual refresh](/reference/Connections/Connections_refreshBrokerageAuthorization) endpoint.

If the connection has become disabled, it can no longer access the latest data from the brokerage, but will continue to return the last available cached state. Please see [this guide](/docs/fix-broken-connections) on how to fix a disabled connection.

Concurrent live holdings requests for the same account fail immediately with HTTP 409 and error code `1166`. Wait for the in-flight request to complete before retrying.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.get_user_holdings(
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### account_id: `String`<a id="account_id-string"></a>
##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[AccountHoldingsAccount](./lib/snaptrade/models/account_holdings_account.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/holdings` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.account_information.list_all_user_accounts`<a id="snaptradeaccount_informationlist_all_user_accounts"></a>

Returns all accounts across all connections known to SnapTrade for the authenticated user.

The `results` list can contain multiple account types in the same response, including investment, deposit, line of credit, annuity, and mortgage accounts. Use the `kind` discriminator to determine the schema for each account.

This endpoint returns Daily data regardless of the customer's plan. Daily data is cached and refreshed once a day, which makes this endpoint fast and well-suited to listing accounts across all of a user's connections in a single call. Exact refresh timing may vary by institution. To get real-time data on Pay as you Go / Real-time, use the [list accounts for a connection endpoint](/reference/Connections/Connections_listConnectionAccounts). Customers on Pay as you Go / Daily can force a refresh with the [manual refresh endpoint](/reference/Connections/Connections_refreshBrokerageAuthorization).


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.list_all_user_accounts(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[AllUserAccountsResponse](./lib/snaptrade/models/all_user_accounts_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/all` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.account_information.list_user_accounts`<a id="snaptradeaccount_informationlist_user_accounts"></a>
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

**Deprecated.** Use the [list all user accounts](/reference/Account%20Information/AccountInformation_listAllUserAccounts) endpoint instead, which returns all account types in a single response, including investment, deposit, line of credit, annuity, and mortgage accounts.

This endpoint will return HTTP 410 Gone for all customers that sign up after December 1, 2026.

Returns all brokerage accounts across all connections known to SnapTrade for the authenticated user.

This endpoint returns Daily data regardless of the customer's plan. Daily data is cached and refreshed once a day, which makes this endpoint fast and well-suited to listing accounts across all of a user's connections in a single call. Exact refresh timing may vary by brokerage. To get real-time data on Pay as you Go / Real-time, use the [list accounts for a connection endpoint](/reference/Connections/Connections_listConnectionAccounts). Customers on Pay as you Go / Daily can force a refresh with the [manual refresh endpoint](/reference/Connections/Connections_refreshBrokerageAuthorization).


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.list_user_accounts(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[Account](./lib/snaptrade/models/account.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.account_information.update_user_account`<a id="snaptradeaccount_informationupdate_user_account"></a>

Updates various properties of a specified account.

#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.account_information.update_user_account(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "accountId_example",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
The ID of the account to update.

#### 🔄 Return<a id="🔄-return"></a>

[Account](./lib/snaptrade/models/account.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}` `PUT`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.api_status.check`<a id="snaptradeapi_statuscheck"></a>

Check whether the API is operational and verify timestamps.

#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.api_status.check
p result
```

#### 🔄 Return<a id="🔄-return"></a>

[Status](./lib/snaptrade/models/status.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.authentication.delete_snap_trade_user`<a id="snaptradeauthenticationdelete_snap_trade_user"></a>

Deletes a registered user and all associated data. This action is irreversible. This API is asynchronous and will return a 200 status code if the request is accepted. The user and all associated data will be queued for deletion. Once deleted, a `USER_DELETED` webhook will be sent.

#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.authentication.delete_snap_trade_user(
  user_id: "snaptrade-user-123",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[DeleteUserResponse](./lib/snaptrade/models/delete_user_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/snapTrade/deleteUser` `DELETE`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.authentication.list_snap_trade_users`<a id="snaptradeauthenticationlist_snap_trade_users"></a>

Returns a list of all registered user IDs. Please note that the response is not currently paginated.

#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.authentication.list_snap_trade_users
p result
```

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/snapTrade/listUsers` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.authentication.login_snap_trade_user`<a id="snaptradeauthenticationlogin_snap_trade_user"></a>

Authenticates a SnapTrade user and returns the Connection Portal URL used for connecting brokerage accounts. Please check [this guide](/docs/implement-connection-portal) for how to integrate the Connection Portal into your app.

Please note that the returned URL expires in 5 minutes.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.authentication.login_snap_trade_user(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  broker: "ALPACA",
  immediate_redirect: true,
  custom_redirect: "https://snaptrade.com",
  reconnect: "8b5f262d-4bb9-365d-888a-202bd3b15fa1",
  connection_type: "read",
  show_close_button: true,
  dark_mode: true,
  locale: "pt-BR",
  connection_portal_version: "v4",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### broker: `String`<a id="broker-string"></a>
Slug of the brokerage to connect the user to. See [the integrations
page](https://support.snaptrade.com/brokerages) for a list of supported
brokerages and their slugs.

##### immediateRedirect: `Boolean`<a id="immediateredirect-boolean"></a>
When set to `true`, user will be redirected back to the partner's site instead
of the connection portal. This parameter is ignored if the connection portal is
loaded inside an iframe. See the [guide on ways to integrate the connection
portal](/docs/implement-connection-portal) for more information.

##### customRedirect: `String`<a id="customredirect-string"></a>
URL to redirect the user to after the user connects their brokerage account.
This parameter is ignored if the connection portal is loaded inside an iframe.
See the [guide on ways to integrate the connection
portal](/docs/implement-connection-portal) for more information.

##### reconnect: `String`<a id="reconnect-string"></a>
The UUID of the brokerage connection to be reconnected. This parameter should be
left empty unless you are reconnecting a disabled connection. See the [guide on
fixing broken connections](/docs/fix-broken-connections) for more information.

##### connectionType: [`ConnectionType`](./lib/snaptrade/models/connection_type.rb)<a id="connectiontype-connectiontypelibsnaptrademodelsconnection_typerb"></a>
Determines connection permissions (default: read) - `read`: Data access only. -
`trade`: Data and trading access. - `trade-if-available`: Attempts to establish
a trading connection if the brokerage supports it, otherwise falls back to
read-only access automatically.

##### showCloseButton: `Boolean`<a id="showclosebutton-boolean"></a>
Controls whether the close (X) button is displayed in the connection portal.
When false, you control closing behavior from your app. Defaults to true.

##### darkMode: `Boolean`<a id="darkmode-boolean"></a>
Enable dark mode for the connection portal. Defaults to false.

##### locale: `String`<a id="locale-string"></a>
Language the connection portal renders in. `en` and `pt-BR` are the languages we
ship; any other language is rejected with a 400. Matching is case- and
separator-insensitive, so `pt-br`, `pt-BR` and `pt_BR` are equivalent, and a
regional tag resolves to the language when we ship it, so `en-US` renders `en`.
Deliberately not an enum: those equivalent spellings are all accepted by the
API, and an enum would have generated SDKs reject them before the request is
sent. Screens without translated copy fall back to English individually.
Defaults to `en`.

##### connectionPortalVersion: [`ConnectionPortalVersion`](./lib/snaptrade/models/connection_portal_version.rb)<a id="connectionportalversion-connectionportalversionlibsnaptrademodelsconnection_portal_versionrb"></a>
Sets the connection portal version to render. Currently only `v4` is supported
and is the default. All other versions are deprecated and will automatically be
set to v4.

#### 🔄 Return<a id="🔄-return"></a>

[AuthenticationLoginSnapTradeUser200Response](./lib/snaptrade/models/authentication_login_snap_trade_user200_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/snapTrade/login` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.authentication.register_snap_trade_user`<a id="snaptradeauthenticationregister_snap_trade_user"></a>

Registers a new SnapTrade user under your Client ID. A user secret will be automatically generated for you and must be properly stored in your system.
Most SnapTrade operations require a user ID and user secret to be passed in as parameters.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.authentication.register_snap_trade_user(
  user_id: "snaptrade-user-123",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### userId: `String`<a id="userid-string"></a>
SnapTrade User ID. This is chosen by the API partner and can be any string that
is a) unique to the user, and b) immutable for the user. It is recommended to
NOT use email addresses for this property because they are usually not
immutable.

#### 🔄 Return<a id="🔄-return"></a>

[UserIDandSecret](./lib/snaptrade/models/user_i_dand_secret.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/snapTrade/registerUser` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.authentication.reset_snap_trade_user_secret`<a id="snaptradeauthenticationreset_snap_trade_user_secret"></a>

Rotates the secret for a SnapTrade user. You might use this if `userSecret` is compromised. Please note that if you call this endpoint and fail to save the new secret, you'll no longer be able to access any data for this user, and your only option will be to delete and recreate the user, then ask them to reconnect.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.authentication.reset_snap_trade_user_secret(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### userId: `String`<a id="userid-string"></a>
SnapTrade User ID. This is chosen by the API partner and can be any string that
is a) unique to the user, and b) immutable for the user. It is recommended to
NOT use email addresses for this property because they are usually not
immutable.

##### userSecret: `String`<a id="usersecret-string"></a>
SnapTrade User Secret. This is a randomly generated string and should be stored
securely. If compromised, please rotate it via the [rotate user secret
endpoint](/reference/Authentication/Authentication_resetSnapTradeUserSecret).

#### 🔄 Return<a id="🔄-return"></a>

[UserIDandSecret](./lib/snaptrade/models/user_i_dand_secret.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/snapTrade/resetUserSecret` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.connections.delete_connection`<a id="snaptradeconnectionsdelete_connection"></a>

Deletes the SnapTrade connection specified by the ID. This will also remove the accounts and holdings data associated with the connection from SnapTrade. This action is irreversible. This endpoint is asynchronous, a 200 response indicates that a task has been queued to delete the connection. Listen for the [`CONNECTION_DELETED` webhook](https://docs.snaptrade.com/docs/webhooks#webhooks-connection_deleted) webhook to know when the deletion has been completed and the data has been removed.

#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.connections.delete_connection(
  connection_id: "87b24961-b51e-4db8-9226-f198f6518a89",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### connection_id: `String`<a id="connection_id-string"></a>
##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[DeleteConnectionConfirmation](./lib/snaptrade/models/delete_connection_confirmation.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/connection/{connectionId}` `DELETE`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.connections.detail_brokerage_authorization`<a id="snaptradeconnectionsdetail_brokerage_authorization"></a>

Returns a single connection for the specified ID.

#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.connections.detail_brokerage_authorization(
  authorization_id: "87b24961-b51e-4db8-9226-f198f6518a89",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### authorization_id: `String`<a id="authorization_id-string"></a>
##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[BrokerageAuthorization](./lib/snaptrade/models/brokerage_authorization.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/authorizations/{authorizationId}` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.connections.disable_brokerage_authorization`<a id="snaptradeconnectionsdisable_brokerage_authorization"></a>

Manually force the specified connection to become disabled. This should only be used for testing a reconnect flow, and never used on production connections.
Will trigger a disconnect as if it happened naturally, and send a [`CONNECTION_BROKEN` webhook](/docs/webhooks#webhooks-connection_broken) for the connection.

This endpoint is available on test keys. If you would like it enabled on production keys as well, please contact support as it is disabled by default.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.connections.disable_brokerage_authorization(
  authorization_id: "87b24961-b51e-4db8-9226-f198f6518a89",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### authorization_id: `String`<a id="authorization_id-string"></a>
##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[BrokerageAuthorizationDisabledConfirmation](./lib/snaptrade/models/brokerage_authorization_disabled_confirmation.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/authorizations/{authorizationId}/disable` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.connections.list_brokerage_authorization_accounts`<a id="snaptradeconnectionslist_brokerage_authorization_accounts"></a>
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

**Deprecated.** Use the [list accounts](/reference/Connections/Connections_listConnectionAccounts) endpoint instead, which returns all account types in a single response, including investment, deposit, line of credit, annuity, and mortgage accounts.

This endpoint will return HTTP 410 Gone for all customers that sign up after December 1, 2026.

Returns all brokerage accounts that belong to the specified connection for the authenticated user.

On Pay as you Go / Real-time, this endpoint refreshes each account's opening date, funding date, and total value live from the brokerage on each call.

On Pay as you Go / Daily, this endpoint returns Daily data. Daily data is cached and refreshed once a day. Exact refresh timing may vary by brokerage. To force a refresh, use the [manual refresh endpoint](/reference/Connections/Connections_refreshBrokerageAuthorization).

Check your API key on the [Customer Dashboard billing page](https://dashboard.snaptrade.com/settings/billing) to see whether your plan includes real-time data.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.connections.list_brokerage_authorization_accounts(
  authorization_id: "87b24961-b51e-4db8-9226-f198f6518a89",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### authorization_id: `String`<a id="authorization_id-string"></a>
##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[Account](./lib/snaptrade/models/account.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/authorizations/{authorizationId}/accounts` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.connections.list_brokerage_authorizations`<a id="snaptradeconnectionslist_brokerage_authorizations"></a>

Returns a list of all connections for the specified user. Note that `Connection` and `Brokerage Authorization` are interchangeable, but the term `Connection` is preferred and used in the doc for consistency.

A connection is usually tied to a single login at a brokerage. A single connection can contain multiple brokerage accounts.

SnapTrade performs de-duping on connections for a given user. If the user has an existing connection with the brokerage, when connecting the brokerage with the same credentials, SnapTrade will return the existing connection instead of creating a new one.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.connections.list_brokerage_authorizations(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[BrokerageAuthorization](./lib/snaptrade/models/brokerage_authorization.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/authorizations` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.connections.list_connection_accounts`<a id="snaptradeconnectionslist_connection_accounts"></a>

Returns all accounts that belong to the specified connection for the authenticated user.

The `results` list can contain multiple account types in the same response, including investment, deposit, line of credit, annuity, and mortgage accounts. Use the `kind` discriminator to determine the schema for each account.

On Pay as you Go / Real-time, this endpoint refreshes each account's opening date and total net value (`net_value`) live from the institution on each call, along with funding date for `investment` accounts.

On Pay as you Go / Daily, this endpoint returns Daily data. Daily data is cached and refreshed once a day. Exact refresh timing may vary by institution. To force a refresh, use the [manual refresh endpoint](/reference/Connections/Connections_refreshBrokerageAuthorization).

Check your API key on the [Customer Dashboard billing page](https://dashboard.snaptrade.com/settings/billing) to see whether your plan includes real-time data.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.connections.list_connection_accounts(
  connection_id: "87b24961-b51e-4db8-9226-f198f6518a89",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### connection_id: `String`<a id="connection_id-string"></a>
##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[ConnectionAccountsResponse](./lib/snaptrade/models/connection_accounts_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/connections/{connectionId}/accounts` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.connections.refresh_brokerage_authorization`<a id="snaptradeconnectionsrefresh_brokerage_authorization"></a>

Trigger a holdings update for all accounts under this connection. Updates will be queued asynchronously. [`ACCOUNT_HOLDINGS_UPDATED` webhook](/docs/webhooks#webhooks-account_holdings_updated) will be sent once the sync completes for each account under the connection.
This endpoint will also trigger a transaction sync for the past day if one has not yet occurred.

**Because of the cost of refreshing a connection, each call to this endpoint incurs an additional charge. You can find the exact cost for your API key on the [Customer Dashboard billing page](https://dashboard.snaptrade.com/settings/billing)**
**Please note this endpoint is disabled for Real-time plans (Personal and Pay as you go) unless SnapTrade uses delayed data for the connection. Real-time connections do not benefit from this feature since data is refreshed when calls are made. Refer to `data_freshness_mode.snaptrade` on a connection to determine this.**


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.connections.refresh_brokerage_authorization(
  authorization_id: "87b24961-b51e-4db8-9226-f198f6518a89",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### authorization_id: `String`<a id="authorization_id-string"></a>
##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[BrokerageAuthorizationRefreshConfirmation](./lib/snaptrade/models/brokerage_authorization_refresh_confirmation.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/authorizations/{authorizationId}/refresh` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.connections.return_rates`<a id="snaptradeconnectionsreturn_rates"></a>

DEPRECATED. Returns a list of rate of return percents for a given connection.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.connections.return_rates(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  authorization_id: "87b24961-b51e-4db8-9226-f198f6518a89",
  timeframes: "ALL,1Y",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### authorization_id: `String`<a id="authorization_id-string"></a>
##### timeframes: `String`<a id="timeframes-string"></a>
Optional comma separated list of rate-of-return timeframes to return. Supported
values are `ALL`, `1Y`, `YTD`, `1M`, `1W`, and `1D`. If omitted, SnapTrade
returns all six supported timeframes.

#### 🔄 Return<a id="🔄-return"></a>

[RateOfReturnResponse](./lib/snaptrade/models/rate_of_return_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/authorizations/{authorizationId}/returnRates` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.connections.sync_brokerage_authorization_transactions`<a id="snaptradeconnectionssync_brokerage_authorization_transactions"></a>

Trigger a transactions sync for all accounts under this connection. Updates will be queued asynchronously. Transactions are not updated intra-day, but calling this endpoint can ensure that the previous day's transactions have been synced. For more information on sync behaviour, see: https://docs.snaptrade.com/docs/syncing


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.connections.sync_brokerage_authorization_transactions(
  authorization_id: "87b24961-b51e-4db8-9226-f198f6518a89",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### authorization_id: `String`<a id="authorization_id-string"></a>
##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[BrokerageAuthorizationTransactionsSyncConfirmation](./lib/snaptrade/models/brokerage_authorization_transactions_sync_confirmation.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/authorizations/{authorizationId}/transactions/sync` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.experimental_endpoints.add_subscription`<a id="snaptradeexperimental_endpointsadd_subscription"></a>

Adds or restores a Trade Detection subscription for a connected brokerage account.
This endpoint requires `userId` and `userSecret` in addition to the partner signature.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.experimental_endpoints.add_subscription(
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  check_interval_seconds: 300,
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### account_id: `String`<a id="account_id-string"></a>
Unique identifier for the connected brokerage account. This is the UUID used to
reference the account in SnapTrade.

##### check_interval_seconds: `Integer`<a id="check_interval_seconds-integer"></a>
How often the subscribed account should be checked for new trades. Must match an
active Trade Detection plan.

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[TradeDetectionSubscription](./lib/snaptrade/models/trade_detection_subscription.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/snapTrade/tradeDetection/subscriptions` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.experimental_endpoints.cancel_subscription`<a id="snaptradeexperimental_endpointscancel_subscription"></a>

Cancels a Trade Detection subscription for a connected brokerage account.
This endpoint requires partner signature authentication only and does not require `userId` or `userSecret`.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.experimental_endpoints.cancel_subscription(
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### account_id: `String`<a id="account_id-string"></a>
Unique identifier for the connected brokerage account. This is the UUID used to
reference the account in SnapTrade.

#### 🔄 Return<a id="🔄-return"></a>

[TradeDetectionCancelSubscriptionResponse](./lib/snaptrade/models/trade_detection_cancel_subscription_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/snapTrade/tradeDetection/subscriptions/cancel` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.experimental_endpoints.get_user_account_order_detail_v2`<a id="snaptradeexperimental_endpointsget_user_account_order_detail_v2"></a>
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

**Deprecated.** Use the [get account order detail](/reference/Account%20Information/AccountInformation_getAccountOrder) endpoint instead.

Returns the detail of a single order using the brokerage order ID provided as a path parameter.

The V2 order response format includes all legs of the order in the `legs` list field.
If the order is single legged, `legs` will be a list of one leg.

This endpoint is always realtime and does not rely on cached data.

This endpoint only returns orders placed through SnapTrade. In other words, orders placed outside of the SnapTrade network are not returned by this endpoint.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.experimental_endpoints.get_user_account_order_detail_v2(
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  brokerage_order_id: "66a033fa-da74-4fcf-b527-feefdec9257e",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### account_id: `String`<a id="account_id-string"></a>
##### brokerage_order_id: `String`<a id="brokerage_order_id-string"></a>
##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[AccountOrderRecordV2](./lib/snaptrade/models/account_order_record_v2.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/orders/details/v2/{brokerageOrderId}` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.experimental_endpoints.get_user_account_orders_v2`<a id="snaptradeexperimental_endpointsget_user_account_orders_v2"></a>
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

**Deprecated.** Use the [list all account orders](/reference/Account%20Information/AccountInformation_getAllAccountOrders) endpoint instead.

Returns a list of recent orders in the specified account.

The V2 order response format will include all legs of each order in the `legs` list field. If the order is single legged, `legs` will be a list of one leg.

If the connection has become disabled, it can no longer access the latest data from the brokerage, but will continue to return the last available cached state. Please see [this guide](/docs/fix-broken-connections) on how to fix a disabled connection.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.experimental_endpoints.get_user_account_orders_v2(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  state: "all",
  days: 30,
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
##### state: `String`<a id="state-string"></a>
defaults to \"all\"

##### days: `Integer`<a id="days-integer"></a>
Number of days in the past to fetch the most recent orders. Defaults to the last
30 days if no value is passed in. Values greater than 90 will be capped at 90.

#### 🔄 Return<a id="🔄-return"></a>

[AccountOrdersV2Response](./lib/snaptrade/models/account_orders_v2_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/orders/v2` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.experimental_endpoints.get_user_account_recent_orders_v2`<a id="snaptradeexperimental_endpointsget_user_account_recent_orders_v2"></a>
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

**Deprecated.** Use the [list all account recent orders](/reference/Account%20Information/AccountInformation_getAllAccountRecentOrders) endpoint instead.

A lightweight endpoint that returns a list of orders executed in the last 24 hours in the specified account using the V2 order format.
This endpoint is realtime and can be used to quickly check if account state has recently changed due to an execution, or check status of recently placed orders.
Differs from /orders in that it is realtime, and only checks the last 24 hours as opposed to the last 30 days.
By default only returns executed orders, but that can be changed by setting *only_executed* to false.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.experimental_endpoints.get_user_account_recent_orders_v2(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  only_executed: true,
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
##### only_executed: `Boolean`<a id="only_executed-boolean"></a>
Defaults to true. Indicates if request should fetch only executed orders. Set to
false to retrieve non executed orders as well

#### 🔄 Return<a id="🔄-return"></a>

[AccountOrdersV2Response](./lib/snaptrade/models/account_orders_v2_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/recentOrders/v2` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.experimental_endpoints.list_subscriptions`<a id="snaptradeexperimental_endpointslist_subscriptions"></a>

Returns active Trade Detection subscriptions for your Client ID. Cancelled subscriptions are not returned.

#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.experimental_endpoints.list_subscriptions
p result
```

#### 🔄 Return<a id="🔄-return"></a>

[TradeDetectionSubscription](./lib/snaptrade/models/trade_detection_subscription.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/snapTrade/tradeDetection/subscriptions` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.management.get_stats`<a id="snaptrademanagementget_stats"></a>

**Beta.** This endpoint and its response schema may change.

Returns user, connection, and connected asset totals for your SnapTrade Client ID. These are the same numbers shown on the Users & Connections page of the SnapTrade Dashboard.

User and connection counts are cached for up to 5 minutes. Connected asset values come from a snapshot calculated once a day; `connected_assets_calculated_at` indicates when it was last calculated.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.management.get_stats(
  currency: "USD",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### currency: `String`<a id="currency-string"></a>
ISO 4217 currency code to express connected asset values in. Defaults to `USD`.

#### 🔄 Return<a id="🔄-return"></a>

[ConnectedAssetPartnerStats](./lib/snaptrade/models/connected_asset_partner_stats.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/management/stats` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.management.get_stats_legacy`<a id="snaptrademanagementget_stats_legacy"></a>
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

**Deprecated.** Use `GET /management/stats` for the beta response with connected asset field names.

Returns user, connection, and connected asset totals for your SnapTrade Client ID. These are the same numbers shown on the Users & Connections page of the SnapTrade Dashboard.

User and connection counts are cached for up to 5 minutes. Connected asset values come from a snapshot calculated once a day; `assets_under_management_calculated_at` indicates when it was last calculated.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.management.get_stats_legacy(
  currency: "USD",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### currency: `String`<a id="currency-string"></a>
ISO 4217 currency code to express connected asset values in. Defaults to `USD`.

#### 🔄 Return<a id="🔄-return"></a>

[PartnerStats](./lib/snaptrade/models/partner_stats.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/snapTrade/stats` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.reference_data.get_partner_info`<a id="snaptradereference_dataget_partner_info"></a>

Returns configurations for your SnapTrade Client ID, including allowed brokerages and data access.

#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.reference_data.get_partner_info
p result
```

#### 🔄 Return<a id="🔄-return"></a>

[PartnerData](./lib/snaptrade/models/partner_data.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/snapTrade/partners` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.reference_data.get_stock_exchanges`<a id="snaptradereference_dataget_stock_exchanges"></a>

Returns a list of all supported Exchanges.

#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.reference_data.get_stock_exchanges
p result
```

#### 🔄 Return<a id="🔄-return"></a>

[Exchange](./lib/snaptrade/models/exchange.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/exchanges` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.reference_data.get_symbols`<a id="snaptradereference_dataget_symbols"></a>

Returns a list of Universal Symbol objects that match the given query. The matching takes into consideration both the ticker and the name of the symbol. Only the first 20 results are returned.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.reference_data.get_symbols(
  substring: "AAPL",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### substring: `String`<a id="substring-string"></a>
The search query for symbols.

#### 🔄 Return<a id="🔄-return"></a>

[UniversalSymbol](./lib/snaptrade/models/universal_symbol.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/symbols` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.reference_data.get_symbols_by_ticker`<a id="snaptradereference_dataget_symbols_by_ticker"></a>

Returns the Universal Symbol object specified by the ticker or the Universal Symbol ID. When a ticker is specified, the first matching result is returned. We largely follow the [Yahoo Finance ticker format](https://help.yahoo.com/kb/SLN2310.html)(click on "Yahoo Finance Market Coverage and Data Delays"). For example, for securities traded on the Toronto Stock Exchange, the symbol has a '.TO' suffix. For securities traded on NASDAQ or NYSE, the symbol does not have a suffix. Share classes and preferred series use SnapTrade's canonical dotted form: use `HBND.U.TO` (not Yahoo's `HBND-U.TO`), `FTN.PR.A.TO` (not `FTN-PA.TO`), and `ECF.PRA` (not `ECF-P-A`). Please use the ticker with the proper suffix and canonical share-class notation for the best results.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.reference_data.get_symbols_by_ticker(
  query: "query_example",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### query: `String`<a id="query-string"></a>
The ticker or Universal Symbol ID to look up the symbol with.

#### 🔄 Return<a id="🔄-return"></a>

[UniversalSymbol](./lib/snaptrade/models/universal_symbol.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/symbols/{query}` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.reference_data.list_all_brokerage_authorization_type`<a id="snaptradereference_datalist_all_brokerage_authorization_type"></a>

Returns a list of all defined Brokerage authorization Type objects.

#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.reference_data.list_all_brokerage_authorization_type(
  brokerage: "QUESTRADE,ALPACA",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### brokerage: `String`<a id="brokerage-string"></a>
Comma separated value of brokerage slugs

#### 🔄 Return<a id="🔄-return"></a>

[BrokerageAuthorizationTypeReadOnly](./lib/snaptrade/models/brokerage_authorization_type_read_only.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/brokerageAuthorizationTypes` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.reference_data.list_all_brokerage_instruments`<a id="snaptradereference_datalist_all_brokerage_instruments"></a>

Returns a list of all brokerage instruments available for a given brokerage. Not all brokerages support this. The ones that don't will return an empty list.

#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.reference_data.list_all_brokerage_instruments(
  slug: "QUESTRADE",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### slug: `String`<a id="slug-string"></a>
A short, unique identifier for the brokerage. It is usually the name of the
brokerage in capital letters and will never change.

#### 🔄 Return<a id="🔄-return"></a>

[BrokerageInstrumentsResponse](./lib/snaptrade/models/brokerage_instruments_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/brokerages/{slug}/instruments` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.reference_data.list_all_brokerages`<a id="snaptradereference_datalist_all_brokerages"></a>

Returns a list of all defined Brokerage objects.

#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.reference_data.list_all_brokerages
p result
```

#### 🔄 Return<a id="🔄-return"></a>

[Brokerage](./lib/snaptrade/models/brokerage.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/brokerages` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.reference_data.list_institutions`<a id="snaptradereference_datalist_institutions"></a>

Returns the public catalog of institutions SnapTrade supports and what each one supports. The response is the same for every caller and needs no authentication. To list the brokerages a specific Client ID can connect to right now, use `GET /brokerages` instead.

A `null` field means the information is not documented yet, never that the institution lacks it. New fields and new enum values may be added over time, so ignore any you don't recognize.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.reference_data.list_institutions
p result
```

#### 🔄 Return<a id="🔄-return"></a>

[Institution](./lib/snaptrade/models/institution.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/institutions` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.reference_data.symbol_search_user_account`<a id="snaptradereference_datasymbol_search_user_account"></a>

Returns a list of Universal Symbol objects that match the given query. The matching takes into consideration both the ticker and the name of the symbol. Only the first 20 results are returned.

The search results are further limited to the symbols supported by the brokerage for which the account is under.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.reference_data.symbol_search_user_account(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  substring: "AAPL",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
##### substring: `String`<a id="substring-string"></a>
The search query for symbols.

#### 🔄 Return<a id="🔄-return"></a>

[UniversalSymbol](./lib/snaptrade/models/universal_symbol.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/symbols` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.trading.cancel_order`<a id="snaptradetradingcancel_order"></a>

Cancels an order in the specified account. Accepts order IDs for all asset types.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.trading.cancel_order(
  brokerage_order_id: "66a033fa-da74-4fcf-b527-feefdec9257e",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### brokerage_order_id: `String`<a id="brokerage_order_id-string"></a>
Order ID returned by brokerage. This is the unique identifier for the order in
the brokerage system.

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[CancelOrderResponse](./lib/snaptrade/models/cancel_order_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/trading/cancel` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.trading.get_cryptocurrency_pair_quote`<a id="snaptradetradingget_cryptocurrency_pair_quote"></a>

Gets a quote for the specified account.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.trading.get_cryptocurrency_pair_quote(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  instrument_symbol: "BTC-USD",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
##### instrument_symbol: `String`<a id="instrument_symbol-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[CryptocurrencyPairQuote](./lib/snaptrade/models/cryptocurrency_pair_quote.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/trading/instruments/cryptocurrencyPairs/{instrumentSymbol}/quote` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.trading.get_option_impact`<a id="snaptradetradingget_option_impact"></a>

Simulates an option order with up to 4 legs and returns the estimated cost and transaction fees without placing it.
Only supported for certain enabled brokerages. Please refer to the [brokerage trading support page](https://support.snaptrade.com/brokerages) for more information on which brokerages support this endpoint.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.trading.get_option_impact(
  order_type: "MARKET",
  time_in_force: "Day",
  legs: [
        {
            "instrument" => {
                "symbol" => "PBI   250718C00006000",
                "instrument_type" => "OPTION",
            },
            "action" => "BUY_TO_OPEN",
            "units" => 1,
        }
    ],
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  client_order_id: "3e8b682d-c901-4b2d-a67f-70f73b04a29e",
  limit_price: "",
  stop_price: "",
  price_effect: "DEBIT",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### order_type: [`MlegOrderTypeStrict`](./lib/snaptrade/models/mleg_order_type_strict.rb)<a id="order_type-mlegordertypestrictlibsnaptrademodelsmleg_order_type_strictrb"></a>
The type of order to place.

##### time_in_force: [`TimeInForceStrict`](./lib/snaptrade/models/time_in_force_strict.rb)<a id="time_in_force-timeinforcestrictlibsnaptrademodelstime_in_force_strictrb"></a>
The Time in Force type for the order. This field indicates how long the order
will remain active before it is executed or expires. Here are the supported
values: - `Day` - Day. The order is valid only for the trading day on which it
is placed. - `GTC` - Good Til Canceled. The order is valid until it is executed
or canceled. - `FOK` - Fill Or Kill. The order must be executed in its entirety
immediately or be canceled completely. - `IOC` - Immediate Or Cancel. The order
must be executed immediately. Any portion of the order that cannot be filled
immediately will be canceled.

##### legs: Array<[`MlegLeg`](./lib/snaptrade/models/mleg_leg.rb)><a id="legs-array"></a>
##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
##### client_order_id: `String`<a id="client_order_id-string"></a>
Canonical 36-character UUID required when placing a Wealthsimple order with two
or more legs. Not required for an impact preview or single-leg request. Reuse it
when retrying the same attempt. SnapTrade retains the ID after success or
failure; reuse by the same user across accounts or placement endpoints returns
409 without submitting again. A 409 does not establish whether the original
attempt was accepted; reconcile it before using a new ID for a genuinely new
order. This protection does not depend on Wealthsimple deduplicating its
external order ID.

##### limit_price: `Float`<a id="limit_price-float"></a>
The limit price. Required if the order type is `LIMIT`, `STOP_LOSS_LIMIT`,
unless `price_effect` is `EVEN` - a net-even order is implicitly priced at 0, so
the field may be omitted and must be `0` if sent.

##### stop_price: `Float`<a id="stop_price-float"></a>
The stop price. Required if the order type is `STOP_LOSS_MARKET`,
`STOP_LOSS_LIMIT`.

##### price_effect: [`MlegPriceEffectStrict`](./lib/snaptrade/models/mleg_price_effect_strict.rb)<a id="price_effect-mlegpriceeffectstrictlibsnaptrademodelsmleg_price_effect_strictrb"></a>
#### 🔄 Return<a id="🔄-return"></a>

[OptionImpact](./lib/snaptrade/models/option_impact.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/trading/options/impact` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.trading.get_order_impact`<a id="snaptradetradingget_order_impact"></a>

Simulates an order and its impact on the account. This endpoint does not place the order with the brokerage. If successful, it returns a `Trade` object and the ID of the object can be used to place the order with the brokerage using the [place checked order endpoint](/reference/Trading/Trading_placeOrder). Please note that the `Trade` object returned expires after 5 minutes. Any order placed using an expired `Trade` will be rejected.

#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.trading.get_order_impact(
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  action: "BUY",
  universal_symbol_id: "2bcd7cc3-e922-4976-bce1-9858296801c3",
  order_type: "Market",
  time_in_force: "Day",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  price: 31.33,
  stop: 31.33,
  units: 10.5,
  notional_value: None,
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### account_id: `String`<a id="account_id-string"></a>
Unique identifier for the connected brokerage account. This is the UUID used to
reference the account in SnapTrade.

##### action: [`ActionStrict`](./lib/snaptrade/models/action_strict.rb)<a id="action-actionstrictlibsnaptrademodelsaction_strictrb"></a>
The action describes the intent or side of a trade. This is either `BUY` or
`SELL`.

##### universal_symbol_id: `String`<a id="universal_symbol_id-string"></a>
Unique identifier for the symbol within SnapTrade. This is the ID used to
reference the symbol in SnapTrade API calls.

##### order_type: [`OrderTypeStrict`](./lib/snaptrade/models/order_type_strict.rb)<a id="order_type-ordertypestrictlibsnaptrademodelsorder_type_strictrb"></a>
The type of order to place. - For `Limit` and `StopLimit` orders, the `price`
field is required. - For `Stop` and `StopLimit` orders, the `stop` field is
required.

##### time_in_force: [`TimeInForceStrict`](./lib/snaptrade/models/time_in_force_strict.rb)<a id="time_in_force-timeinforcestrictlibsnaptrademodelstime_in_force_strictrb"></a>
The Time in Force type for the order. This field indicates how long the order
will remain active before it is executed or expires. Here are the supported
values: - `Day` - Day. The order is valid only for the trading day on which it
is placed. - `GTC` - Good Til Canceled. The order is valid until it is executed
or canceled. - `FOK` - Fill Or Kill. The order must be executed in its entirety
immediately or be canceled completely. - `IOC` - Immediate Or Cancel. The order
must be executed immediately. Any portion of the order that cannot be filled
immediately will be canceled.

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### price: `Float`<a id="price-float"></a>
The limit price for `Limit` and `StopLimit` orders.

##### stop: `Float`<a id="stop-float"></a>
The price at which a stop order is triggered for `Stop` and `StopLimit` orders.

##### units: [`Float`](./lib/snaptrade/models/float.rb)<a id="units-floatlibsnaptrademodelsfloatrb"></a>
##### notional_value: [`NotionalValue`](./lib/snaptrade/models/notional_value.rb)<a id="notional_value-notionalvaluelibsnaptrademodelsnotional_valuerb"></a>
#### 🔄 Return<a id="🔄-return"></a>

[ManualTradeAndImpact](./lib/snaptrade/models/manual_trade_and_impact.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/trade/impact` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.trading.get_user_account_option_quotes`<a id="snaptradetradingget_user_account_option_quotes"></a>
![Deprecated](https://img.shields.io/badge/deprecated-yellow)

**Deprecated.** This endpoint was sunset on October 1, 2026 and now always returns `410 Gone`.

Returns a quote for a single option contract. The option contract is specified using in the 21 character OCC format. For example `AAPL  251114C00240000` represents a call option on AAPL expiring on 2025-11-14 with a strike price of $240. For more information on the OCC format, see [here](https://en.wikipedia.org/wiki/Option_symbol#OCC_format)
**Note:** These are derived values and are not suitable for trading purposes.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.trading.get_user_account_option_quotes(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  symbol: "AAPL  251219C00150000",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
##### symbol: `String`<a id="symbol-string"></a>
The OCC-formatted option symbol.

#### 🔄 Return<a id="🔄-return"></a>

[OptionQuote](./lib/snaptrade/models/option_quote.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/quotes/options` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.trading.get_user_account_quotes`<a id="snaptradetradingget_user_account_quotes"></a>

Returns a maximum of 10 quotes from the brokerage for the specified symbols and account.

The quotes returned can be delayed depending on the brokerage the account belongs to. It is highly recommended that you use your own market data provider for real-time quotes instead of relying on this endpoint.

**This endpoint is not a substitute for a market data provider. Frequent polling of this endpoint may result in the disabling of your keys**

This endpoint does not work for options quotes.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.trading.get_user_account_quotes(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  symbols: "symbols_example",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  use_ticker: true,
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### symbols: `String`<a id="symbols-string"></a>
List of Universal Symbol IDs or tickers to get quotes for. When providing
multiple values, use a comma as separator. Maximum of 10 values allowed

##### account_id: `String`<a id="account_id-string"></a>
##### use_ticker: `Boolean`<a id="use_ticker-boolean"></a>
Should be set to `True` if `symbols` are comprised of tickers. Defaults to
`False` if not provided.

#### 🔄 Return<a id="🔄-return"></a>

[SymbolsQuotesInner](./lib/snaptrade/models/symbols_quotes_inner.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/quotes` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.trading.place_complex_order`<a id="snaptradetradingplace_complex_order"></a>

Places a complex conditional order (OCO, OTO, or OTOCO).
Only supported on certain brokerages.
Please refer to the [brokerage trading support page](https://support.snaptrade.com/brokerages) for details on which brokerages support complex orders and which types they support.

- **OCO** (One Cancels the Other): Two peer orders; when one fills the other is cancelled.
- **OTO** (One Triggers the Other): A trigger order that, when filled, activates a conditional order.
- **OTOCO** (One Triggers a One Cancels the Other): A trigger order that, when filled, activates an OCO pair of two peer orders.

Option OCO peers must trade the same OCC option symbol with the same closing
action and positive whole-contract quantity.

On tastytrade, option OCO supports closing an existing long or short option
position with one `Limit` order and one `Stop` or `StopLimit` order. Both
`PEER` orders must use `SELL_TO_CLOSE` or both must use `BUY_TO_CLOSE`, with
`Day` or `GTC` time in force. Opening option OCOs are not supported.

On enabled Webull US v3 accounts, option OCO supports closing an existing long
option position with one `Limit` take-profit order and one `Stop` stop-loss order.
Both `PEER` orders must use `SELL_TO_CLOSE`, `Day`, the same OCC option symbol,
and the same positive whole-contract quantity. Webull receives these as
`STOP_PROFIT` and `STOP_LOSS` orders sharing a combo ID, without a MASTER order.
Opening option OCOs, `BUY_TO_CLOSE`, `StopLimit`, and other option order pairs
are not supported on Webull. Equity complex-order behavior is unchanged.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.trading.place_complex_order(
  type: "OTO",
  orders: [
        {
            "order_role" => "TRIGGER",
            "action" => "BUY",
            "instrument" => {
                "symbol" => "AAPL",
                "type" => "EQUITY",
            },
            "order_type" => "Market",
            "units" => 1,
            "time_in_force" => "Day",
            "price" => 31.33,
            "stop" => 29.5,
        }
    ],
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  client_order_id: "550e8400-e29b-41d4-a716-446655440000",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### type: [`ManualTradeFormComplexType`](./lib/snaptrade/models/manual_trade_form_complex_type.rb)<a id="type-manualtradeformcomplextypelibsnaptrademodelsmanual_trade_form_complex_typerb"></a>
The complex order type. - `OCO`: One Cancels the Other — two peer orders. -
`OTO`: One Triggers the Other — a trigger order and a conditional order. -
`OTOCO`: One Triggers a One Cancels the Other — a trigger order and two peer
orders.

##### orders: Array<[`ComplexOrderLeg`](./lib/snaptrade/models/complex_order_leg.rb)><a id="orders-array"></a>
The orders that make up the complex order. Required counts and roles per type: -
`OCO`: exactly 2 orders, both `PEER` - `OTO`: exactly 2 orders, one `TRIGGER`
and one `CONDITIONAL` - `OTOCO`: exactly 3 orders, one `TRIGGER` and two `PEER`

##### account_id: `String`<a id="account_id-string"></a>
The ID of the account to execute the trade on.

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### client_order_id: [`String`](./lib/snaptrade/models/string.rb)<a id="client_order_id-stringlibsnaptrademodelsstringrb"></a>
#### 🔄 Return<a id="🔄-return"></a>

[ComplexOrderResponse](./lib/snaptrade/models/complex_order_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/trading/complex` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.trading.place_crypto_order`<a id="snaptradetradingplace_crypto_order"></a>

Places an order in the specified account.
This endpoint does not compute the impact to the account balance from the order before submitting the order.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.trading.place_crypto_order(
  instrument: {
        "symbol" => "BTC",
        "type" => "CRYPTOCURRENCY",
    },
  side: "BUY",
  type: "MARKET",
  time_in_force: "GTC",
  amount: "123.45",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  limit_price: "123.45",
  stop_price: "123.45",
  post_only: false,
  expiration_date: "2024-01-01T00:00:00Z",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### instrument: [`CryptoTradingInstrument`](./lib/snaptrade/models/crypto_trading_instrument.rb)<a id="instrument-cryptotradinginstrumentlibsnaptrademodelscrypto_trading_instrumentrb"></a>
##### side: [`ActionStrict`](./lib/snaptrade/models/action_strict.rb)<a id="side-actionstrictlibsnaptrademodelsaction_strictrb"></a>
The action describes the intent or side of a trade. This is either `BUY` or
`SELL`.

##### type: [`CryptoOrderFormType`](./lib/snaptrade/models/crypto_order_form_type.rb)<a id="type-cryptoorderformtypelibsnaptrademodelscrypto_order_form_typerb"></a>
The type of order to place.

##### time_in_force: [`CryptoOrderFormTimeInForce`](./lib/snaptrade/models/crypto_order_form_time_in_force.rb)<a id="time_in_force-cryptoorderformtimeinforcelibsnaptrademodelscrypto_order_form_time_in_forcerb"></a>
The Time in Force type for the order. This field indicates how long the order
will remain active before it is executed or expires. - `GTC` - Good Til
Canceled. The order is valid until it is executed or canceled. - `FOK` - Fill Or
Kill. The order must be executed in its entirety immediately or be canceled
completely. - `IOC` - Immediate Or Cancel. The order must be executed
immediately. Any portion of the order that cannot be filled immediately will be
canceled. - `GTD` - Good Til Date. The order is valid until the specified date.

##### amount: `Float`<a id="amount-float"></a>
The amount of the base currency to buy or sell.

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
##### limit_price: `Float`<a id="limit_price-float"></a>
The limit price. Required if the order type is `LIMIT`, `STOP_LOSS_LIMIT` or
`TAKE_PROFIT_LIMIT`.

##### stop_price: `Float`<a id="stop_price-float"></a>
The stop price. Required if the order type is `STOP_LOSS_MARKET`,
`STOP_LOSS_LIMIT`, `TAKE_PROFIT_MARKET` or `TAKE_PROFIT_LIMIT`.

##### post_only: `Boolean`<a id="post_only-boolean"></a>
Valid and required only for order type `LIMIT`. If true orders that would be
filled immediately are rejected to avoid incurring TAKER fees.

##### expiration_date: `Time`<a id="expiration_date-time"></a>
The expiration date of the order. Required if the time_in_force is `GTD`.

#### 🔄 Return<a id="🔄-return"></a>

[OrderUpdatedResponse](./lib/snaptrade/models/order_updated_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/trading/crypto` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.trading.place_force_order`<a id="snaptradetradingplace_force_order"></a>

Places a brokerage order in the specified account. The order could be rejected by the brokerage if it is invalid or if the account does not have sufficient funds.

This endpoint does not compute the impact to the account balance from the order and any potential commissions before submitting the order to the brokerage. If that is desired, you can use the [check order impact endpoint](/reference/Trading/Trading_getOrderImpact).

It's recommended to trigger a manual refresh of the account after placing an order to ensure the account is up to date. You can use the [manual refresh](/reference/Connections/Connections_refreshBrokerageAuthorization) endpoint for this.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.trading.place_force_order(
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  action: "BUY",
  order_type: "Market",
  time_in_force: "Day",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  universal_symbol_id: "2bcd7cc3-e922-4976-bce1-9858296801c3",
  symbol: "AAPL",
  trading_session: "REGULAR",
  expiry_date: "2026-08-21T23:27:55.027Z",
  price: 31.33,
  stop: 31.33,
  units: 10.5,
  notional_value: None,
  client_order_id: "550e8400-e29b-41d4-a716-446655440000",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### account_id: `String`<a id="account_id-string"></a>
Unique identifier for the connected brokerage account. This is the UUID used to
reference the account in SnapTrade.

##### action: [`ActionStrictWithOptions`](./lib/snaptrade/models/action_strict_with_options.rb)<a id="action-actionstrictwithoptionslibsnaptrademodelsaction_strict_with_optionsrb"></a>
The action describes the intent or side of a trade. This is either `BUY` or
`SELL` for Equity symbols or `BUY_TO_OPEN`, `BUY_TO_CLOSE`, `SELL_TO_OPEN` or
`SELL_TO_CLOSE` for Options.

##### order_type: [`OrderTypeStrict`](./lib/snaptrade/models/order_type_strict.rb)<a id="order_type-ordertypestrictlibsnaptrademodelsorder_type_strictrb"></a>
The type of order to place. - For `Limit` and `StopLimit` orders, the `price`
field is required. - For `Stop` and `StopLimit` orders, the `stop` field is
required.

##### time_in_force: [`ManualTradePlaceTimeInForceStrict`](./lib/snaptrade/models/manual_trade_place_time_in_force_strict.rb)<a id="time_in_force-manualtradeplacetimeinforcestrictlibsnaptrademodelsmanual_trade_place_time_in_force_strictrb"></a>
The Time in Force type for the order. This field indicates how long the order
will remain active before it is executed or expires. Here are the supported
values: - `Day` - Day. The order is valid only for the trading day on which it
is placed. - `GTC` - Good Til Canceled. The order is valid until it is executed
or canceled. - `FOK` - Fill Or Kill. The order must be executed in its entirety
immediately or be canceled completely. - `IOC` - Immediate Or Cancel. The order
must be executed immediately. Any portion of the order that cannot be filled
immediately will be canceled. - `GTD` - Good Til Date. The order is valid until
`expiry_date`, which is required. Not available for market orders. GTD orders
are only available on certain brokerages. Visit
https://support.snaptrade.com/brokerages for brokerage support.

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### universal_symbol_id: [`String`](./lib/snaptrade/models/string.rb)<a id="universal_symbol_id-stringlibsnaptrademodelsstringrb"></a>
The universal symbol ID of the security to trade. Must be 'null' if `symbol` is
provided, otherwise must be provided.

##### symbol: `String`<a id="symbol-string"></a>
The security's trading ticker symbol. If 'symbol' is provided, then
'universal_symbol_id' must be 'null'.

##### trading_session: [`TradingSession`](./lib/snaptrade/models/trading_session.rb)<a id="trading_session-tradingsessionlibsnaptrademodelstrading_sessionrb"></a>
The trading session for the order. This field indicates which market session the
order will be placed in. This is only available for certain brokerages. Defaults
to REGULAR. Here are the supported values: - `REGULAR` - Regular trading hours.
- `EXTENDED` - Extended trading hours.

##### expiry_date: `Time`<a id="expiry_date-time"></a>
Timestamp in [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) format
indicating when the order expires. Required when `time_in_force` is `GTD`.
Include a timezone offset or `Z` for UTC; if no timezone is provided, UTC is
assumed. GTD orders are only available on certain brokerages. Visit
https://support.snaptrade.com/brokerages for brokerage support.

##### price: `Float`<a id="price-float"></a>
The limit price for `Limit` and `StopLimit` orders.

##### stop: `Float`<a id="stop-float"></a>
The price at which a stop order is triggered for `Stop` and `StopLimit` orders.

##### units: [`Float`](./lib/snaptrade/models/float.rb)<a id="units-floatlibsnaptrademodelsfloatrb"></a>
For Equity orders, this represents the number of shares for the order. This can
be a decimal for fractional orders. Must be `null` if `notional_value` is
provided. If placing an Option order, this field represents the number of
contracts to buy or sell. (e.g., 1 contract = 100 shares).

##### notional_value: [`NotionalValue`](./lib/snaptrade/models/notional_value.rb)<a id="notional_value-notionalvaluelibsnaptrademodelsnotional_valuerb"></a>
##### client_order_id: [`String`](./lib/snaptrade/models/string.rb)<a id="client_order_id-stringlibsnaptrademodelsstringrb"></a>
#### 🔄 Return<a id="🔄-return"></a>

[AccountOrderRecord](./lib/snaptrade/models/account_order_record.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/trade/place` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.trading.place_mleg_order`<a id="snaptradetradingplace_mleg_order"></a>

Places a multi-leg option order. Only supported on certain option trading brokerages. https://support.snaptrade.com/brokerages has information on brokerage trading support

Wealthsimple placement with two or more legs requires a canonical UUID `client_order_id`. Reuse it for retries of the same attempt. SnapTrade returns 409 for an ID already used by that user, including across accounts and after a lost placement response. Reconcile the original attempt before submitting a genuinely new order with a new ID.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.trading.place_mleg_order(
  order_type: "MARKET",
  time_in_force: "Day",
  legs: [
        {
            "instrument" => {
                "symbol" => "PBI   250718C00006000",
                "instrument_type" => "OPTION",
            },
            "action" => "BUY_TO_OPEN",
            "units" => 1,
        }
    ],
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  client_order_id: "3e8b682d-c901-4b2d-a67f-70f73b04a29e",
  limit_price: "",
  stop_price: "",
  price_effect: "DEBIT",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### order_type: [`MlegOrderTypeStrict`](./lib/snaptrade/models/mleg_order_type_strict.rb)<a id="order_type-mlegordertypestrictlibsnaptrademodelsmleg_order_type_strictrb"></a>
The type of order to place.

##### time_in_force: [`TimeInForceStrict`](./lib/snaptrade/models/time_in_force_strict.rb)<a id="time_in_force-timeinforcestrictlibsnaptrademodelstime_in_force_strictrb"></a>
The Time in Force type for the order. This field indicates how long the order
will remain active before it is executed or expires. Here are the supported
values: - `Day` - Day. The order is valid only for the trading day on which it
is placed. - `GTC` - Good Til Canceled. The order is valid until it is executed
or canceled. - `FOK` - Fill Or Kill. The order must be executed in its entirety
immediately or be canceled completely. - `IOC` - Immediate Or Cancel. The order
must be executed immediately. Any portion of the order that cannot be filled
immediately will be canceled.

##### legs: Array<[`MlegLeg`](./lib/snaptrade/models/mleg_leg.rb)><a id="legs-array"></a>
##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
##### client_order_id: `String`<a id="client_order_id-string"></a>
Canonical 36-character UUID required when placing a Wealthsimple order with two
or more legs. Not required for an impact preview or single-leg request. Reuse it
when retrying the same attempt. SnapTrade retains the ID after success or
failure; reuse by the same user across accounts or placement endpoints returns
409 without submitting again. A 409 does not establish whether the original
attempt was accepted; reconcile it before using a new ID for a genuinely new
order. This protection does not depend on Wealthsimple deduplicating its
external order ID.

##### limit_price: `Float`<a id="limit_price-float"></a>
The limit price. Required if the order type is `LIMIT`, `STOP_LOSS_LIMIT`,
unless `price_effect` is `EVEN` - a net-even order is implicitly priced at 0, so
the field may be omitted and must be `0` if sent.

##### stop_price: `Float`<a id="stop_price-float"></a>
The stop price. Required if the order type is `STOP_LOSS_MARKET`,
`STOP_LOSS_LIMIT`.

##### price_effect: [`MlegPriceEffectStrict`](./lib/snaptrade/models/mleg_price_effect_strict.rb)<a id="price_effect-mlegpriceeffectstrictlibsnaptrademodelsmleg_price_effect_strictrb"></a>
#### 🔄 Return<a id="🔄-return"></a>

[MlegOrderResponse](./lib/snaptrade/models/mleg_order_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/trading/options` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.trading.place_order`<a id="snaptradetradingplace_order"></a>

Places the previously checked order with the brokerage. The `tradeId` is obtained from the [check order impact endpoint](/reference/Trading/Trading_getOrderImpact). If you prefer to place the order without checking for impact first, you can use the [place order endpoint](/reference/Trading/Trading_placeForceOrder).

It's recommended to trigger a manual refresh of the account after placing an order to ensure the account is up to date. You can use the [manual refresh](/reference/Connections/Connections_refreshBrokerageAuthorization) endpoint for this.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.trading.place_order(
  trade_id: "139e307a-82f7-4402-b39e-4da7baa87758",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  wait_to_confirm: true,
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### trade_id: `String`<a id="trade_id-string"></a>
Obtained from calling the [check order impact
endpoint](/reference/Trading/Trading_getOrderImpact)

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### wait_to_confirm: `Boolean`<a id="wait_to_confirm-boolean"></a>
Optional, defaults to true. Determines if a wait is performed to check on order
status. If false, latency will be reduced but orders returned will be more
likely to be of status `PENDING` as we will not wait to check on the status
before responding to the request.

#### 🔄 Return<a id="🔄-return"></a>

[AccountOrderRecord](./lib/snaptrade/models/account_order_record.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/trade/{tradeId}` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.trading.place_simple_order`<a id="snaptradetradingplace_simple_order"></a>

**Beta.** Places a single-leg or multi-leg order using a common request format for equities, equity options, futures, and future options. Breaking changes are possible while this endpoint is in beta.

Equity and equity-option orders use the existing brokerage trading capabilities. Futures are supported on tastytrade, Webull US, and TradeStation (live and SIM); future options are supported on tastytrade and TradeStation (live and SIM). Order types, time in force, optional fields, and strategy combinations remain subject to brokerage support. See the [brokerage trading support page](https://support.snaptrade.com/brokerages).

An order may contain equity/option legs or future/future_option legs, but cannot mix those two families. Equity/option strategies must share the same underlying symbol. Each strategy is submitted as one brokerage order; unsupported strategies are never split into independent orders. Tastytrade supports single-leg outright futures and up to four future-option legs, and does not support multi-leg market orders.

Webull US supports single-leg futures orders with buy or sell actions and positive whole-contract quantities. Supported order types are market, limit, stop, and stop_limit, with day or gtc duration. Futures options, multi-leg futures, trailing stops, and Webull Canada futures trading are not supported. Webull determines contract availability, margin requirements, and valid price increments.

TradeStation and TradeStation SIM support single-leg futures and futures-option orders in Futures accounts, with positive whole-contract quantities. Supported order types are market, limit, stop, and stop_limit, with day, gtc, ioc, or fok duration, subject to the contract and route's supported combinations. Futures use buy/sell; futures options use the open/close option actions. Multi-leg futures-family strategies are not supported. Prices are forwarded without rounding; TradeStation determines contract availability, permissions, margin requirements, and valid price increments.

All string choices use lower snake_case and are case-sensitive. Symbols retain their native format: equity tickers, OCC equity-option symbols, or brokerage-native futures symbols. For tastytrade, use the exact BrokerageInstrument ticker, including any spaces. For Webull US, use a specific unprefixed futures contract symbol such as ESZ6; slash-prefixed aliases, continuous/root-only symbols, and whitespace are not accepted. For TradeStation, use a specific two-digit-year contract such as ESZ26 or @ESZ26, or a futures-option symbol such as `ESZ26 C6000`, preserving the space and any session alias. The optional @ prefix is supported for dated futures contracts and is forwarded unchanged. Slash-prefixed aliases and root-only continuous symbols such as @ES are not accepted. A futures symbol does not need to be present in SnapTrade's local instrument catalog to submit an order.

A successful response contains only the brokerage order ID. Use the existing order endpoints to retrieve order details.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.trading.place_simple_order(
  order_type: "stop_limit",
  time_in_force: "day",
  legs: [
        {
            "instrument" => {
                "kind" => "future",
                "symbol" => "/ESZ6",
            },
            "action" => "buy",
            "units" => "1.25",
        }
    ],
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  limit_price: "1.25",
  stop_price: "1.25",
  price_effect: "debit",
  client_order_id: "550e8400-e29b-41d4-a716-446655440000",
  expiry_date: "2026-12-18T20:00:00Z",
  notional_value: "1.25",
  trading_session: "regular",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### order_type: [`SimpleTradeFormOrderType`](./lib/snaptrade/models/simple_trade_form_order_type.rb)<a id="order_type-simpletradeformordertypelibsnaptrademodelssimple_trade_form_order_typerb"></a>
##### time_in_force: [`SimpleTradeFormTimeInForce`](./lib/snaptrade/models/simple_trade_form_time_in_force.rb)<a id="time_in_force-simpletradeformtimeinforcelibsnaptrademodelssimple_trade_form_time_in_forcerb"></a>
Order duration, subject to brokerage and execution-path support. gtd requires
expiry_date and a non-market single-leg equity/option order. Existing single-leg
option routing does not support ioc. Futures and multi-leg orders do not support
gtd through this endpoint. Webull US futures only support day and gtc.
TradeStation futures and futures options accept day, gtc, ioc, and fok, subject
to the contract and route's supported combinations.

##### legs: Array<[`SimpleTradeLeg`](./lib/snaptrade/models/simple_trade_leg.rb)><a id="legs-array"></a>
Legs of one brokerage order. Use equity/option legs or future/future_option
legs, without mixing the two families. Brokerage strategy and leg-count limits
apply.

##### account_id: `String`<a id="account_id-string"></a>
The ID of the account to execute the trade on.

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### limit_price: [`Float`](./lib/snaptrade/models/float.rb)<a id="limit_price-floatlibsnaptrademodelsfloatrb"></a>
Required for limit and stop_limit orders, except that multi-leg price_effect
even implies zero. Must be omitted or null for market and stop orders. For
multi-leg orders this is the net strategy price. Negative prices are accepted
only for futures-family orders, subject to brokerage support.

##### stop_price: [`Float`](./lib/snaptrade/models/float.rb)<a id="stop_price-floatlibsnaptrademodelsfloatrb"></a>
Required for stop and stop_limit orders. Must be omitted or null for market and
limit orders. Must be positive for equity/option orders; futures-family trigger
prices are subject to brokerage support.

##### price_effect: [`SimpleTradeFormPriceEffect`](./lib/snaptrade/models/simple_trade_form_price_effect.rb)<a id="price_effect-simpletradeformpriceeffectlibsnaptrademodelssimple_trade_form_price_effectrb"></a>
Only applicable to multi-leg limit and stop_limit orders. Requirements and
supported values depend on the brokerage; tastytrade requires credit or debit.
even implies a zero limit_price, which may be omitted and must be zero if
supplied. Single-leg price effects are derived from the action.

##### client_order_id: [`String`](./lib/snaptrade/models/string.rb)<a id="client_order_id-stringlibsnaptrademodelsstringrb"></a>
Canonical UUID. Required for Wealthsimple multi-leg placement regardless of
client-order-ID enablement; reuse it when retrying the same attempt.
Wealthsimple multi-leg attempts retain the ID after success or failure, and
reuse by the same user across accounts or placement endpoints returns 409
without another submission. A 409 does not establish whether the original
attempt was accepted; reconcile it before creating a new order with a new ID.
Optional for other orders, forwarded where the existing execution path supports
it and for tastytrade, Webull US, and TradeStation futures-family orders. Other
orders require the existing client-order-ID enablement; when disabled the value
is ignored. Brokerage behavior on duplicates varies. OAuth requests also reject
a client_order_id the user has already used with 409. Tastytrade uses this as
external-identifier for correlation and does not deduplicate submissions. For
Webull US futures, SnapTrade converts the supplied UUID (or its generated order
UUID) to lowercase 32-character hexadecimal without hyphens. The original
supplied UUID remains in SnapTrade's trade audit; the converted value is
returned as brokerage_order_id for subsequent order reads. For TradeStation live
and SIM, SnapTrade encodes the supplied UUID (or its generated order UUID) as
22-character URL-safe base64 without padding and sends it as OrderConfirmID for
brokerage duplicate prevention; the response contains TradeStation's separate
order ID.

##### expiry_date: `Time`<a id="expiry_date-time"></a>
ISO 8601 expiry timestamp, required for gtd and invalid with other durations. A
missing timezone is treated as UTC. Supported only through existing single-leg
Public and Sandbox execution paths.

##### notional_value: [`Float`](./lib/snaptrade/models/float.rb)<a id="notional_value-floatlibsnaptrademodelsfloatrb"></a>
Positive order value, supported only for a single-equity market order on
eligible brokerages and partners. Mutually exclusive with leg units. Omit or set
units to null when supplied.

##### trading_session: [`SimpleTradeFormTradingSession`](./lib/snaptrade/models/simple_trade_form_trading_session.rb)<a id="trading_session-simpletradeformtradingsessionlibsnaptrademodelssimple_trade_form_trading_sessionrb"></a>
extended uses existing single-leg equity/option brokerage support and requires
extended-hours enablement. Futures and multi-leg orders only accept regular.

#### 🔄 Return<a id="🔄-return"></a>

[SimpleTradeResponse](./lib/snaptrade/models/simple_trade_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/trading/simple` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.trading.preview_crypto_order`<a id="snaptradetradingpreview_crypto_order"></a>

Previews an order using the specified account.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.trading.preview_crypto_order(
  instrument: {
        "symbol" => "BTC",
        "type" => "CRYPTOCURRENCY",
    },
  side: "BUY",
  type: "MARKET",
  time_in_force: "GTC",
  amount: "123.45",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  limit_price: "123.45",
  stop_price: "123.45",
  post_only: false,
  expiration_date: "2024-01-01T00:00:00Z",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### instrument: [`CryptoTradingInstrument`](./lib/snaptrade/models/crypto_trading_instrument.rb)<a id="instrument-cryptotradinginstrumentlibsnaptrademodelscrypto_trading_instrumentrb"></a>
##### side: [`ActionStrict`](./lib/snaptrade/models/action_strict.rb)<a id="side-actionstrictlibsnaptrademodelsaction_strictrb"></a>
The action describes the intent or side of a trade. This is either `BUY` or
`SELL`.

##### type: [`CryptoOrderFormType`](./lib/snaptrade/models/crypto_order_form_type.rb)<a id="type-cryptoorderformtypelibsnaptrademodelscrypto_order_form_typerb"></a>
The type of order to place.

##### time_in_force: [`CryptoOrderFormTimeInForce`](./lib/snaptrade/models/crypto_order_form_time_in_force.rb)<a id="time_in_force-cryptoorderformtimeinforcelibsnaptrademodelscrypto_order_form_time_in_forcerb"></a>
The Time in Force type for the order. This field indicates how long the order
will remain active before it is executed or expires. - `GTC` - Good Til
Canceled. The order is valid until it is executed or canceled. - `FOK` - Fill Or
Kill. The order must be executed in its entirety immediately or be canceled
completely. - `IOC` - Immediate Or Cancel. The order must be executed
immediately. Any portion of the order that cannot be filled immediately will be
canceled. - `GTD` - Good Til Date. The order is valid until the specified date.

##### amount: `Float`<a id="amount-float"></a>
The amount of the base currency to buy or sell.

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
##### limit_price: `Float`<a id="limit_price-float"></a>
The limit price. Required if the order type is `LIMIT`, `STOP_LOSS_LIMIT` or
`TAKE_PROFIT_LIMIT`.

##### stop_price: `Float`<a id="stop_price-float"></a>
The stop price. Required if the order type is `STOP_LOSS_MARKET`,
`STOP_LOSS_LIMIT`, `TAKE_PROFIT_MARKET` or `TAKE_PROFIT_LIMIT`.

##### post_only: `Boolean`<a id="post_only-boolean"></a>
Valid and required only for order type `LIMIT`. If true orders that would be
filled immediately are rejected to avoid incurring TAKER fees.

##### expiration_date: `Time`<a id="expiration_date-time"></a>
The expiration date of the order. Required if the time_in_force is `GTD`.

#### 🔄 Return<a id="🔄-return"></a>

[CryptoOrderPreview](./lib/snaptrade/models/crypto_order_preview.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/trading/crypto/preview` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.trading.replace_order`<a id="snaptradetradingreplace_order"></a>

Replaces an existing pending order with a new one. The way this works is brokerage dependent, but usually involves cancelling
the existing order and placing a new one. The order's brokerage_order_id may or may not change, be sure to use the one
returned in the response going forward. Only supported on some brokerages


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.trading.replace_order(
  brokerage_order_id: "66a033fa-da74-4fcf-b527-feefdec9257e",
  action: "BUY",
  order_type: "Market",
  time_in_force: "Day",
  account_id: "2bcd7cc3-e922-4976-bce1-9858296801c3",
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  price: 31.33,
  symbol: "AAPL",
  stop: 31.33,
  units: 10.5,
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### brokerage_order_id: `String`<a id="brokerage_order_id-string"></a>
Order ID returned by brokerage. This is the unique identifier for the order in
the brokerage system.

##### action: [`ActionStrictWithOptions`](./lib/snaptrade/models/action_strict_with_options.rb)<a id="action-actionstrictwithoptionslibsnaptrademodelsaction_strict_with_optionsrb"></a>
The action describes the intent or side of a trade. This is either `BUY` or
`SELL` for Equity symbols or `BUY_TO_OPEN`, `BUY_TO_CLOSE`, `SELL_TO_OPEN` or
`SELL_TO_CLOSE` for Options.

##### order_type: [`OrderTypeStrict`](./lib/snaptrade/models/order_type_strict.rb)<a id="order_type-ordertypestrictlibsnaptrademodelsorder_type_strictrb"></a>
The type of order to place. - For `Limit` and `StopLimit` orders, the `price`
field is required. - For `Stop` and `StopLimit` orders, the `stop` field is
required.

##### time_in_force: [`TimeInForceStrict`](./lib/snaptrade/models/time_in_force_strict.rb)<a id="time_in_force-timeinforcestrictlibsnaptrademodelstime_in_force_strictrb"></a>
The Time in Force type for the order. This field indicates how long the order
will remain active before it is executed or expires. Here are the supported
values: - `Day` - Day. The order is valid only for the trading day on which it
is placed. - `GTC` - Good Til Canceled. The order is valid until it is executed
or canceled. - `FOK` - Fill Or Kill. The order must be executed in its entirety
immediately or be canceled completely. - `IOC` - Immediate Or Cancel. The order
must be executed immediately. Any portion of the order that cannot be filled
immediately will be canceled.

##### account_id: `String`<a id="account_id-string"></a>
The ID of the account to execute the trade on.

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### price: `Float`<a id="price-float"></a>
The limit price for `Limit` and `StopLimit` orders.

##### symbol: `String`<a id="symbol-string"></a>
The security's trading ticker symbol. Use the OCC symbol to replace an option
order.

##### stop: `Float`<a id="stop-float"></a>
The price at which a stop order is triggered for `Stop` and `StopLimit` orders.

##### units: [`Float`](./lib/snaptrade/models/float.rb)<a id="units-floatlibsnaptrademodelsfloatrb"></a>
#### 🔄 Return<a id="🔄-return"></a>

[AccountOrderRecord](./lib/snaptrade/models/account_order_record.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/trading/replace` `POST`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


### `snaptrade.trading.search_cryptocurrency_pair_instruments`<a id="snaptradetradingsearch_cryptocurrency_pair_instruments"></a>

Searches cryptocurrency pairs instruments accessible to the specified account. Both `base` and `quote` are optional. Omit both for a full list of cryptocurrency pairs.


#### 🛠️ Usage<a id="🛠️-usage"></a>

```ruby
result = snaptrade.trading.search_cryptocurrency_pair_instruments(
  user_id: "snaptrade-user-123",
  user_secret: "adf2aa34-8219-40f7-a6b3-60156985cc61",
  account_id: "917c8734-8470-4a3e-a18f-57c3f2ee6631",
  base: "BTC",
  quote: "USD",
)
p result
```

#### ⚙️ Parameters<a id="⚙️-parameters"></a>

##### user_id: `String`<a id="user_id-string"></a>
##### user_secret: `String`<a id="user_secret-string"></a>
##### account_id: `String`<a id="account_id-string"></a>
##### base: `String`<a id="base-string"></a>
##### quote: `String`<a id="quote-string"></a>
#### 🔄 Return<a id="🔄-return"></a>

[TradingSearchCryptocurrencyPairInstruments200Response](./lib/snaptrade/models/trading_search_cryptocurrency_pair_instruments200_response.rb)

#### 🌐 Endpoint<a id="🌐-endpoint"></a>

`/accounts/{accountId}/trading/instruments/cryptocurrencyPairs` `GET`

[🔙 **Back to Table of Contents**](#table-of-contents)

---


## Author<a id="author"></a>
This TypeScript package is automatically generated by [Konfig](https://konfigthis.com)
