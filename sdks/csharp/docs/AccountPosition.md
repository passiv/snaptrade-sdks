# SnapTrade.Net.Model.AccountPosition
Describes a single position.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Instrument** | [**Instrument**](Instrument.md) | Instrument metadata for a V2 position. Use &#x60;kind&#x60; to determine which schema is present. | 
**Units** | **decimal?** | The number of units held in the position. Positive numbers indicate long positions and negative numbers indicate short positions. For equity awards, the units still in the award, vested and unvested. | [optional] 
**Price** | **decimal?** | Last known market price _per share_. The freshness of this price depends on the brokerage. Some brokerages provide real-time prices, while others provide delayed prices. It is recommended that you rely on your own third-party market data provider for most up to date prices. For equity awards, the value of one unit implied by the institution&#39;s own figures; for employee stock options and stock appreciation rights that is the intrinsic value of one option, not the share price. | [optional] 
**CostBasis** | **decimal?** | Book price or average purchase price for the position. For options, this is per-share. | [optional] 
**Currency** | **string** | ISO-4217 currency code for the position &#x60;price&#x60; and &#x60;cost_basis&#x60;. | [optional] 
**CashEquivalent** | **bool** | Present for mutual fund positions and for other instrument kinds when true. A true value means the position is also counted in cash balance or buying power. | [optional] 
**GrantedUnits** | **decimal** | Equity award positions only. The original size of the grant, when the institution reports it. | [optional] 
**VestedUnits** | **decimal** | Equity award positions only. The part of &#x60;units&#x60; that has vested and is still in the award: shares awaiting delivery, or options and rights that can be exercised. | [optional] 
**VestingSchedule** | [**List&lt;VestingScheduleEntry&gt;**](VestingScheduleEntry.md) | Equity award positions only. The award&#39;s vesting tranches or vesting rows, as the institution reports them. | [optional] 
**TaxLots** | [**List&lt;TaxLot&gt;**](TaxLot.md) | List of tax lots for the given position. Disabled by default; enable via the Customer Dashboard Add-ons page. When enabled, this field is included for security positions (&#x60;stock&#x60;, &#x60;preferred_stock&#x60;, &#x60;adr&#x60;, &#x60;etf&#x60;, &#x60;mutualfund&#x60;, &#x60;cef&#x60;, &#x60;crypto&#x60;, &#x60;bond&#x60;, and &#x60;other&#x60;). For these positions, an empty list means no tax lot data is available. Availability varies by brokerage and position. This field is omitted for options, futures, future options, CFDs, tokenized assets, and cash, or when the feature is disabled. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

