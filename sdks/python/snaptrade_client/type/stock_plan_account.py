# coding: utf-8

"""
    SnapTrade

    Connect brokerage accounts to your app for live positions and trading.  ## Rate limiting  Two limits apply to requests signed with your `clientId`. The stricter one wins, and exceeding either returns `429 Too Many Requests`.  - **Customer-level** — 250 requests/minute by default, scoped to your   `clientId` and applied across all endpoints. Reported in   `X-RateLimit-Limit`, `X-RateLimit-Remaining` and `X-RateLimit-Reset`. - **Account-level** — 10 requests/minute per account, scoped to   (`clientId`, `accountId`). All covered operations for one account draw on   the same bucket — reading balances and reading positions share it — and   enforcement does not depend on the HTTP method, so updating an account   consumes the same bucket as reading it. Only enforced for Personal users,   and only for integrations it has been rolled out to — it is not yet in   force for every Personal integration. It also does not apply on every   operation that documents a 429 below. Where it applies it is reported in   `X-RateLimit-Account-Limit`, `X-RateLimit-Account-Remaining` and   `X-RateLimit-Account-Reset`. Do not read the absence of those headers as   proof the limit is off — some configurations omit the rate limit headers   while still enforcing the limit, so header absence tells you nothing   about your allowance.  On a 429, `X-RateLimit-Remaining: 0` means you hit the customer-level limit and `X-RateLimit-Account-Remaining: 0` means the account-level one. Wait for the corresponding `*-Reset` value (seconds) before retrying, or fall back to exponential backoff with jitter.  Not every 429 is explained by those headers. A separate per-authenticated-user limit, reported in no `X-RateLimit-*` header, covers OAuth-authenticated requests and signed requests in configurations where the customer-level limit is not in effect — on the operations that use the default throttles. A few operations override those and are governed by the customer-level limit alone. The two do not stack: a signed request governed by the customer-level limit above is not additionally subject to the per-user one. If a 429 arrives with no header at zero — or with no `X-RateLimit-*` headers at all — honour `Retry-After` and back off. Treat the remaining counts as a hint, not a guarantee that the next request will succeed.  Because the customer-level limit applies everywhere, any signed request can return 429.  **OAuth-authenticated requests are an exception.** They are not subject to the customer-level limit and do not receive `X-RateLimit-Limit`, `X-RateLimit-Remaining` or `X-RateLimit-Reset` — do not wait on those headers or design around a customer-level allowance on this path. The account-level limit still applies to them on the account-data endpoints above, reported in the `X-RateLimit-Account-*` headers. On operations using the default throttles the per-user limit above applies to them as well, so an OAuth request can be rejected while the account headers still show capacity; on the few operations that override those throttles, OAuth callers have no per-user ceiling at all. Drive retries from `Retry-After` and exponential backoff with jitter rather than from the headers.  See https://docs.snaptrade.com/docs/ratelimiting. 

    The version of the OpenAPI document: 1.0.0
    Contact: api@snaptrade.com
    Created by: https://snaptrade.com/
"""

from datetime import datetime, date
import typing
from enum import Enum
from typing_extensions import TypedDict, Literal, TYPE_CHECKING

from snaptrade_client.type.connection_account_status import ConnectionAccountStatus
from snaptrade_client.type.stock_plan_account_net_value import StockPlanAccountNetValue
from snaptrade_client.type.stock_plan_account_sync_status import StockPlanAccountSyncStatus
from snaptrade_client.type.stock_plan_account_unvested_value import StockPlanAccountUnvestedValue
from snaptrade_client.type.stock_plan_account_vested_value import StockPlanAccountVestedValue

class RequiredStockPlanAccount(TypedDict):
    # Discriminator for the account kind.
    kind: Literal["stock_plan"]

    # Unique identifier for the connected institution account. This is the UUID used to reference the account in SnapTrade.
    id: str

    # Unique identifier for the connection (brokerage_authorization_id). This is the UUID used to reference the connection in SnapTrade.
    connection_id: str

    sync_status: StockPlanAccountSyncStatus


class OptionalStockPlanAccount(TypedDict, total=False):
    status: ConnectionAccountStatus

    # A display name for the account. Either assigned by the user or by the institution itself.
    display_name: typing.Optional[str]

    # The account number assigned by the institution, masked to the last 4 characters (e.g. `****4821`). Omitted when the institution does not provide an account number.
    masked_account_number: str

    # A stable and unique account identifier provided by the institution. Will be set to null if not provided. When present, can be used to check if a user has connected the same institution account across multiple connections.
    institution_account_id: typing.Optional[str]

    # Unique identifier for the institution that holds the account.
    institution_id: str

    # Timestamp in [ISO 8601](https://en.wikipedia.org/wiki/ISO_8601) format indicating when the account was opened at the institution. Only populated for institutions that expose this data; `null` for all other institutions.
    opening_date: typing.Optional[datetime]

    # The account type as provided by the institution.
    raw_type: typing.Optional[str]

    # The kind of award plan the account holds, normalized across institutions. Omitted when the institution reports every plan in one account. - `restricted_stock_unit`: Restricted stock units. - `employee_stock_option`: Employee stock options. - `stock_appreciation_right`: Stock appreciation rights. - `restricted_stock_award`: Restricted stock awards. - `performance_award`: Performance awards. - `espp`: An employee stock purchase plan. - `other`: Another kind of plan. 
    plan_type: Literal["restricted_stock_unit", "employee_stock_option", "stock_appreciation_right", "restricted_stock_award", "performance_award", "espp", "other"]

    vested_value: typing.Optional[StockPlanAccountVestedValue]

    unvested_value: typing.Optional[StockPlanAccountUnvestedValue]

    net_value: typing.Optional[StockPlanAccountNetValue]

class StockPlanAccount(RequiredStockPlanAccount, OptionalStockPlanAccount):
    pass
