

# VestingScheduleEntry

One vesting tranche or vesting row of an equity award. Every field is optional and appears only when the institution reports it.

## Properties

| Name | Type | Description | Notes |
|------------ | ------------- | ------------- | -------------|
|**date** | **LocalDate** | The vesting date. |  [optional] |
|**status** | **String** | State of the tranche.   - unvested   - vested   - exercisable   - exercised   - cancelled   - distributed  |  [optional] |
|**vestedUnits** | **BigDecimal** | Vested units, as the institution reports them. Usually the vested units of this tranche. Some institutions instead report the award&#39;s running total as of &#x60;date&#x60;. Left out when the institution reports zero for a tranche and gives no status or unvested units to explain it. |  [optional] |
|**unvestedUnits** | **BigDecimal** | Unvested units, as the institution reports them. Some institutions report the award&#39;s remaining total as of &#x60;date&#x60;. |  [optional] |
|**strikePrice** | **BigDecimal** | Exercise price of this tranche, when it is reported per tranche. |  [optional] |
|**expirationDate** | **LocalDate** | Last day the options or rights of this tranche can be exercised, when it is reported per tranche. An expiry that applies to the whole award is on the instrument instead. |  [optional] |



