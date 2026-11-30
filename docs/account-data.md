# Account Data

An account represents a unique account at a brokerage, like an individual account, or a 401k retirement account. A connection can have multiple accounts. The same brokerage account can also belong to multiple connections. For example a joint account between two individual account holders are visible under each account holder’s connection. With a connected account, you can call any SnapTrade account data API to get information about the account, its holdings, and its history.

## Account Details

:api[AccountInformation_getAccountDetails]

The account object contains information such as the account `kind`, institution, sync status, and balance information. It supports investment, deposit, line of credit, annuity, and mortgage accounts; use the `kind` field to determine which other fields are present.

## Positions

:api[AccountInformation_getAllAccountPositions]

Positions are the current holdings of the account excluding cash. This includes many asset classes such as stocks, ETFs, and fixed income.

## Balances

:api[AccountInformation_getUserAccountBalance]

Balances are the current cash holdings and buying power of the account. In some cases, brokerages will allow holding many currencies in an account and these will be returned as separate balances.

## Orders

:api[AccountInformation_getAllAccountOrders]
:api[AccountInformation_getAllAccountRecentOrders]
:api[AccountInformation_getAccountOrder]

Orders are how a broker keeps track of trading activity in an account. This differs from account activities in the following ways:

- Is updated intraday
- Contains all orders placed at the broker regardless if they resulted in a change in position, including cancelled orders and pending orders
- Often has more granular timestamps than account activities
- Only looks back a few months at most

## Activities

:api[AccountInformation_getAccountTransactions]

Activities record the transaction history for the account. Each activity documents a change in position for the account, including deposits, withdrawals, fees, dividends, buys and sells. This differs from Orders in the following ways:

- Activities are updated once daily
- Activities may not have timestamps of when the transaction occurred (only the date)
- Activities only contain transactions that resulted in a change of position to the account, no pending or cancelled orders
- Often has years of history for the account, sometimes the entire account history since inception

### Activity types

Every activity has a `type`. SnapTrade does a best effort to classify each brokerage's transactions under a common set of types, with extra focus on what we consider the most important ones (buys, sells, contributions, dividends, withdrawals, etc). When we encounter a transaction that doesn't fit into one of our common types, `type` is the value that the brokerage uses to identify it, so treat `type` as an open-ended string rather than a fixed list.

These are the most common types and how to handle them:

| Category | Type | Description | How to handle |
| --- | --- | --- | --- |
| Trades | `BUY` | Asset bought. | Positive `units`, negative `amount`. `price` is the price per unit. |
| Trades | `SELL` | Asset sold. | Negative `units`, positive `amount`. `price` is the price per unit. |
| Trades | `BUY_TO_OPEN` | Option bought to open a long position. | Handle like a `BUY` of the option contract in `instrument`. `price` is per share of the contract. |
| Trades | `BUY_TO_CLOSE` | Option bought to close a short position. | Handle like a `BUY` of the option contract in `instrument`. `price` is per share of the contract. |
| Trades | `SELL_TO_OPEN` | Option sold to open a short position. | Handle like a `SELL` of the option contract in `instrument`. `price` is per share of the contract. |
| Trades | `SELL_TO_CLOSE` | Option sold to close a long position. | Handle like a `SELL` of the option contract in `instrument`. `price` is per share of the contract. |
| Cash & fees | `CONTRIBUTION` | Cash contribution (deposit) into the account. | Positive `amount`, usually with no `instrument`. |
| Cash & fees | `WITHDRAWAL` | Cash withdrawal from the account. | Negative `amount`, usually with no `instrument`. |
| Cash & fees | `INTEREST` | Interest deposited into the account. | Positive `amount`. |
| Cash & fees | `FEE` | Fee withdrawn from the account. | Negative `amount`. This is a standalone charge, separate from the `fee` field recorded on other activities. |
| Cash & fees | `TAX` | A tax related fee. | Negative `amount`. |
| Dividends & income | `DIVIDEND` | Dividend payout. | Positive `amount`. `instrument` is the security that paid it. |
| Dividends & income | `SUBSTITUTE_DIVIDEND` | Payment in lieu of a dividend. | Handle like a `DIVIDEND`. |
| Dividends & income | `CAPITAL_GAINS_LONG` | Long-term capital-gain distribution. | Cash income from the fund in `instrument`, like a `DIVIDEND`. |
| Dividends & income | `CAPITAL_GAINS_SHORT` | Short-term capital-gain distribution. | Cash income from the fund in `instrument`, like a `DIVIDEND`. |
| Dividends & income | `REI` | Dividend reinvestment. | Shares bought with a dividend. Adds `units` to the position in `instrument`. |
| Dividends & income | `STOCK_DIVIDEND` | Dividend distributed as shares instead of cash. | Adds `units` to the position in `instrument` with no cash paid. |
| Options | `OPTIONEXPIRATION` | Option expiration event. | The option contract in `instrument` leaves the account. Not a trade. |
| Options | `OPTIONASSIGNMENT` | Option assignment event. | The option contract in `instrument` leaves the account. Not a trade. |
| Options | `OPTIONEXERCISE` | Option exercise event. | The option contract in `instrument` leaves the account. Not a trade. |
| Corporate actions | `SPLIT` | A stock share split. | Changes the number of `units` held with no cash movement. |
| Corporate actions | `ADJUSTMENT` | A one-time adjustment of the account's cash balance or shares of an asset. | Apply `amount` and `units` as reported. |
| Transfers | `TRANSFER` | Transfer of asset(s) from one account to another. | Moves cash or `units` in or out of the account. Not a trade. |
| Transfers | `EXTERNAL_ASSET_TRANSFER_IN` | Incoming transfer of an asset from an external account. | Adds `units` to the account. Not a trade. |
| Transfers | `EXTERNAL_ASSET_TRANSFER_OUT` | Outgoing transfer of an asset to an external account. | Removes `units` from the account. Not a trade. |

This list is not exhaustive. We usually recommend you try not to individually handle every type beyond the most common ones, and instead rely on the other fields, which mean the same thing regardless of `type`:

- `amount` is the cash effect of the activity, denominated in `priced_in`. If it is positive it represents gaining cash, if it is negative it represents spending cash.
- `units` is the effect on the position in `instrument`. If it is positive the account gained units, if it is negative units left the account.
- `instrument` is the security involved. It is `null` when the activity has no identifiable instrument, as with a cash deposit.

So a `BUY` has positive units and a negative amount, a `SELL` has negative units and a positive amount, and an activity with a type you don't recognize, a positive amount and no units is cash coming into the account. Note that `amount`, `units`, `price` and `fee` are returned as decimal strings.

Check [our API Spec](https://docs.snaptrade.com/reference/Account%20Information/AccountInformation_getAccountTransactions) for the full response schema, and the [Sandbox guide](https://docs.snaptrade.com/docs/sandbox) for a longer list of types you can test against.

---

See also:
- [Webhooks](https://docs.snaptrade.com/docs/webhooks)
- [Getting Started with SnapTrade](https://docs.snaptrade.com/docs/getting-started)
