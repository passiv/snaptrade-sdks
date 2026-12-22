

# InstrumentTrading

What the institution allows for the instrument in a standard individual account. The top-level `status` and `fractional` describe regular trading hours.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**status** | **InstrumentTradingStatus** |  |  |
|**fractional** | **InstrumentTradingStatus** |  |  |
|**sessions** | [**List&lt;InstrumentTradingSession&gt;**](InstrumentTradingSession.md) | Trading outside regular hours. Lists both &#x60;pre_post&#x60; and &#x60;overnight&#x60;, with &#x60;null&#x60; values where the institution doesn&#39;t tell us. Empty for crypto, mutual funds and futures, which have no separate sessions. |  |



