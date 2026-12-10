# How We Bill at SnapTrade

This document explains every component of SnapTrade's Commercial billing process so you know exactly what you're paying for, when you'll be invoiced, and how payments work.

Personal users are currently completely free. Commercial customers may be billed based on connected users, API usage, platform fees, or monthly minimums depending on their agreement. If you are deciding which customer model applies to your integration, start with [SnapTrade Personal vs Commercial](https://docs.snaptrade.com/docs/personal-vs-commercial).

The standard Launch plan has a **$100 USD monthly platform fee**. With Daily data, that fee includes your first **100 app-managed connected users** each month. The platform fee also applies to OAuth apps. For a limited time, users who connect through SnapTrade Personal via OAuth have no per-user charge. The Build plan is free for development and testing, and Custom pricing depends on your agreement. See [Pricing](https://snaptrade.com/pricing) for current rates.

---

## Billing Cycle

SnapTrade bills Commercial customers on a **monthly** cycle. Each regular monthly invoice covers usage from the 1st through the last day of the previous calendar month. Regular monthly invoices are generated on the **1st of each month**. If you cancel your plan, a final invoice is generated at cancellation.

### First-month proration

If you activate your Launch plan partway through a calendar month, your first platform fee is prorated from your activation date. Your first invoice includes this prorated fee plus any applicable usage charges.

### Cancellation and your final invoice

When you cancel your plan, a final invoice is generated for the current billing month. Your platform fee, if applicable, is prorated based on when you cancel, so you only pay for the portion of the month your plan was active.

Your final invoice also includes any applicable usage charges for that billing period.

Your cancellation invoice is separate from invoices for previous months. An invoice generated on November 1 covers October, while an invoice generated when you cancel in November covers November. Cancelling does not remove any outstanding balance from earlier invoices.

---

## What We Charge For

A Commercial monthly invoice can include up to four types of charges:

### 1. Connected Users (Tiered Pricing)

SnapTrade counts each **unique connected user** once per billing period, even if they have multiple brokerage connections. A user counts if they had a completed brokerage connection or a [periodic sync event](https://docs.snaptrade.com/docs/syncing) during the period, even if the connection later became inactive. Incomplete connections do not count. For app-managed users, SnapTrade uses the `user_id` assigned when you create the user. See the [SnapTrade user creation documentation](https://docs.snaptrade.com/docs/getting-started#getting-started-users).

Monthly charges for app-managed connected users depend on the Launch data option.

- **Daily data.** The platform fee covers users 1–100. Each additional connected user costs **$1.00 per month**, starting with user 101.
- **Real-time data.** Each connected user costs **$2.00 per month** in addition to the platform fee, starting with the first user.

For a full month of Launch Daily, 100 app-managed connected users cost $100. With 125 users, the 25 additional users cost $25, bringing the total to **$125**. Both totals exclude other usage charges, add-ons, and taxes.

**Example of negotiated Custom pricing**

Custom agreements can have progressively lower rates for users above agreed thresholds. Contact support to discuss volume pricing. The following table illustrates one such agreement.

| Tier | User Range | Per-User Fee |
|------|-----------|--------------|
| 1    | 0 - 100   | $2.00        |
| 2    | 101 - 500 | $1.75        |
| 3    | 501+      | $1.50        |

With 250 connected users in this example, the connected-user charge would be:
- 100 users x $2.00 = $200.00
- 150 users x $1.75 = $262.50
- **Connected-user subtotal: $462.50**, before any platform fee, other usage charges, or taxes.

### 2. Manual Refreshes

If your Commercial agreement with SnapTrade contains pricing for manual refreshes, they will be charged according to the following details.

When your application triggers a manual data refresh (sync) for a user's account, billing depends on your plan. Manual Sync is included with Launch Real-time and costs **$0.05 per connection per sync** with Launch Daily. Custom pricing depends on your agreement.

### 3. Recent Orders API Calls

If your Commercial plan includes provisions for the `/recentOrders` endpoint, each API call to this endpoint is billed at a per-call rate defined in your agreement.

Launch plan real-time customers have this feature included at no extra charge although this feature may be subject to rate limits at higher volumes.

### 4. Platform Fee / Monthly Minimum

The Launch plan has a **$100 USD platform fee per month**, including for OAuth apps. This fee applies regardless of the number of connected users or API call volume.

Custom plans may include a fixed **platform fee** that is charged every month regardless of usage. This fee is independent of your user count or API call volume. On custom plans it is possible to bundle in a certain number of connected users with the Platform Fee.

Custom plans may include a **monthly minimum fee**. If your usage-based charges (connected users + manual refreshes + recent orders calls) fall below this minimum, you will be charged the monthly minimum instead. The platform fee, if applicable, is added on top of the monthly minimum.

---

## Optional add-ons

Commercial production customers may have additional charges for optional features.

Tax Lots costs $0.50 USD per eligible connected user per month on Commercial production keys. It is free on Personal and Commercial Build keys.

Tax Lots charges are separate from standard plan charges. See the [Tax Lots guide](https://docs.snaptrade.com/docs/tax-lots) for eligibility, proration and cancellation details.

---

## Invoice Total

A Commercial invoice total is calculated as:

```
  Connected-user charges after applying included users and any pricing tiers
+ Manual refresh charges (if applicable)
+ Recent orders API call charges (if applicable)
─────────────────────────────────────────
= Usage subtotal (or monthly minimum if applicable, whichever is greater)
+ Platform fee (if applicable)
─────────────────────────────────────────
= Subtotal
+ Sales Tax (if applicable)
─────────────────────────────────────────
= Invoice total
```

---

## What Happens If an Invoice Goes Unpaid

SnapTrade takes the following steps for overdue Commercial invoices:

1. **Reminder emails** are sent on the 1st of each month to customers with any invoices past their due date. The email includes the total outstanding amount, your production API key slug, and the date your keys will be disabled if payment is not received.

2. **API key disablement** occurs automatically after the grace period expires (see Payment Terms table above). The default value for grace period is five (5) business days. When your keys are disabled:
   - Your production API keys stop working.
   - All outstanding unpaid invoices are marked uncollectible in our system but it is still possible to pay them.
   - Invoicing continues so that charges are tracked, but new invoices generated while disabled are also generated in an uncollectible status.

3. **Automatic re-enablement** is checked every hour. Your API keys are automatically restored once:
   - All overdue invoices are paid or voided, **and**
   - At least one payment was made **after** the suspension occurred (to confirm the balance has been settled).

---

## Viewing Your Billing Details

Commercial customers can use the [SnapTrade Dashboard](https://dashboard.snaptrade.com/settings/billing) to view invoices, download PDFs, and manage payment methods.

---

## Questions?

If you have questions about your Commercial bill or need to discuss your pricing, reach out to your SnapTrade account contact or email the billing address provided in your invoice communications.
