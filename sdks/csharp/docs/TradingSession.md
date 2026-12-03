# SnapTrade.Net.Model.TradingSession
The trading session for the order. This field indicates which market session the order will be placed in. This is only available for certain brokerages. Defaults to REGULAR. Here are the supported values:   - `REGULAR` - Regular trading hours.   - `EXTENDED` - For eligible US equities, SnapTrade selects the brokerage's extended or overnight session at submission. Each brokerage determines eligible symbols, order types, time in force and whether an unfilled order expires or continues into another session. Brokers without an overnight route retain their existing handling, which can include queuing or rejection. 

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

