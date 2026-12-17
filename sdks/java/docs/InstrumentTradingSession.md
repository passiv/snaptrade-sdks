

# InstrumentTradingSession

What the institution allows for the instrument in one session outside regular hours.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**session** | [**SessionEnum**](#SessionEnum) | The trading session.   - &#x60;pre_post&#x60;: Pre-market and after-hours trading.   - &#x60;overnight&#x60;: Trading between the end of after-hours and the start of pre-market.  |  |
|**status** | **InstrumentTradingStatus** |  |  |
|**fractional** | **InstrumentTradingStatus** |  |  |



## Enum: SessionEnum

| Name | Value |
|---- | -----|
| PRE_POST | &quot;pre_post&quot; |
| OVERNIGHT | &quot;overnight&quot; |



