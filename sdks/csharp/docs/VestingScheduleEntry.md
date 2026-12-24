# SnapTrade.Net.Model.VestingScheduleEntry
One vesting tranche or vesting row of an equity award. Every field is optional and appears only when the institution reports it.

## Properties

Name | Type | Description | Notes
------------ | ------------- | ------------- | -------------
**Date** | **DateTime** | The vesting date. | [optional] 
**Status** | **string** | State of the tranche.   - unvested   - vested   - exercisable   - exercised   - cancelled   - distributed  | [optional] 
**VestedUnits** | **decimal** | Vested units, as the institution reports them. Usually the vested units of this tranche. Some institutions instead report the award&#39;s running total as of &#x60;date&#x60;. Left out when the institution reports zero for a tranche and gives no status or unvested units to explain it. | [optional] 
**UnvestedUnits** | **decimal** | Unvested units, as the institution reports them. Some institutions report the award&#39;s remaining total as of &#x60;date&#x60;. | [optional] 
**StrikePrice** | **decimal** | Exercise price of this tranche, when it is reported per tranche. | [optional] 
**ExpirationDate** | **DateTime** | Last day the options or rights of this tranche can be exercised, when it is reported per tranche. An expiry that applies to the whole award is on the instrument instead. | [optional] 

[[Back to Model list]](../README.md#documentation-for-models) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to README]](../README.md)

