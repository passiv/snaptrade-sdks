# Rate Limiting

The SnapTrade API uses rate limiting to protect against bursts of incoming traffic and help maximize stability. Sending too many requests in quick succession will trigger error responses with HTTP status code `429`.

The limits that apply depend on how the request is authenticated and which limits are enabled for your integration:

1. **Customer-level rate limiting** -- a shared limit across signed API-key requests from your `clientId`. OAuth bearer requests are exempt from this limit.
2. **Account-level rate limiting** -- a [per-account](https://docs.snaptrade.com/docs/account-data) limit on covered account data operations, when enabled. It can apply to signed API-key requests and OAuth requests.
3. **Per-user rate limiting** -- an additional limit on operations using the default throttles. It applies to OAuth requests and to signed requests when the customer-level limit is not enforcing a limit. It does not stack with the customer-level limit on signed requests governed by that limit. Operations that override the default throttles can behave differently.

A request must pass every limit that applies. Remaining capacity in one bucket does not guarantee that the request will succeed.

When you exceed a rate limit, the API returns an HTTP status code `429` with a response body indicating how long to wait before retrying:

```json
{"detail":"Request was throttled. Expected available in 7 seconds.","status_code":429,"code":"0000"}
```

## Customer-Level Rate Limiting

For signed API-key requests, the customer-level limit is **250 requests per minute** by default when enabled, shared across endpoints and accounts for your `clientId`. OAuth bearer requests do not consume this allowance. If you need a higher limit, paid customers can [contact SnapTrade support](mailto:support@snaptrade.com) to request an increase.

### Response Headers

The following headers report customer-level usage on signed API-key responses where available. OAuth bearer responses do not include these customer-level headers:

| Header | Description |
|---|---|
| `X-RateLimit-Limit` | The maximum number of requests you can make per minute. |
| `X-RateLimit-Remaining` | The number of requests remaining in the current rolling window. |
| `X-RateLimit-Reset` | The number of seconds until the next minutely rate limit resets. |

These are rolling limits that look at the trailing 60 seconds.

## Account-Level Rate Limiting

When enabled for your integration, the SnapTrade API enforces a **per-account** rate limit on covered account data operations. This limit is **10 requests per minute per account** by default.

Account-level limiting is rolled out selectively. It is not enabled for every Personal integration, and Commercial customers can also be enrolled selectively. Do not assume that your authentication mode or customer type exempts you from this limit.

For signed requests, account-level rate limiting is scoped to the combination of your `clientId` and the `accountId` in the request URL. For OAuth requests, it is scoped to the calling OAuth application and the account, with a separate bucket for each application. This means:

- Different accounts have **separate** rate limit buckets. Exhausting the limit on one account does not affect requests to other accounts.
- Different endpoints for the **same account share** a single bucket. For example, fetching balances and positions for the same account both count toward that account's limit.

### Affected Endpoints

Covered account data operations include:

- :api[AccountInformation_getAccountDetails]
- :api[AccountInformation_getAccountBalancesV2]
- :api[AccountInformation_getUserAccountBalance]
- :api[AccountInformation_getAllAccountPositions]
- :api[AccountInformation_getAllAccountOrders]
- :api[AccountInformation_getAllAccountRecentOrders]
- :api[AccountInformation_getAccountOrder]
- :api[AccountInformation_getAccountTransactions]
- :api[AccountInformation_getAccountActivities]
- :api[Trading_getUserAccountQuotes]

> **Note:** While the per-account rate limit allows up to 10 requests per minute, these endpoints should not be polled at this frequency. See [API Polling Patterns](https://docs.snaptrade.com/docs/launch-guide#launch-guide-2-api-polling-patterns) for recommended usage patterns.

### Response Headers

When account-level rate limiting is active, the following headers report the account bucket where available. Missing headers do not prove that the account limit is disabled:

| Header | Description |
|---|---|
| `X-RateLimit-Account-Limit` | The maximum number of requests allowed per minute for this account. |
| `X-RateLimit-Account-Remaining` | The number of requests remaining for this account in the current rolling window. |
| `X-RateLimit-Account-Reset` | The number of seconds until the next request slot opens up for this account. This value counts down as time passes, reflecting the actual time until the oldest request in the window expires. |

These are rolling limits that look at the trailing 60 seconds.

## How the Limits Interact

For signed API-key requests governed by the customer-level limit, a covered account operation must also pass the account-level limit when enabled. OAuth requests bypass the customer-level limit, but can still hit account-level or per-user limits. Per-user limits are not reported in `X-RateLimit-*` headers.

On a `429`, `X-RateLimit-Remaining: 0` identifies an exhausted customer bucket, and `X-RateLimit-Account-Remaining: 0` identifies an exhausted account bucket. A `429` can also occur while these headers show remaining capacity, or without these headers at all. Honor `Retry-After` when provided and use exponential backoff with jitter; do not treat a positive remaining count as permission to retry immediately.

## Common Causes and Mitigations

- **Aggressive syncs**: Syncing user portfolios all at once increases the chance of hitting the applicable rate limits. Space out data syncs over time, and rotate across accounts rather than polling a single account repeatedly.
- **Polling a single account**: Rapidly polling the same account for updates (e.g., order status) will quickly exhaust the per-account limit. Use webhooks where available, or poll at intervals of at least 15 seconds per account.
- **Increased user signup volumes**: A sudden influx of new users (e.g., after announcing a new integration) can spike customer-level usage. Space out onboarding requests over a period of time.

## Best Practices for Handling 429s

You should add logic to your integration to watch for `429` responses from the API and handle them with a retry mechanism.

- **Honor retry timing**: Use `Retry-After` when provided. If a customer or account header identifies the exhausted bucket, also wait for its `X-RateLimit-Reset` or `X-RateLimit-Account-Reset` value (seconds). If multiple waits apply, use the longest.
- **Use exponential backoff**: If headers are unavailable or you prefer a general approach, retry with exponential backoff. A `429` without customer or account headers still requires backoff.
- **Add jitter**: Introduce randomness into your retry timing to prevent [thundering herd problems](https://en.wikipedia.org/wiki/Thundering_herd_problem).
- **Spread requests across accounts**: If you need to sync multiple accounts, round-robin across them rather than exhausting one account's limit before moving to the next.
