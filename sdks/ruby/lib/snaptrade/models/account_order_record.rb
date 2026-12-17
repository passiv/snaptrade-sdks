=begin
#SnapTrade

#Connect brokerage accounts to your app for live positions and trading.  ## Rate limiting  Two limits apply to requests signed with your `clientId`. The stricter one wins, and exceeding either returns `429 Too Many Requests`.  - **Customer-level** — 250 requests/minute by default, scoped to your   `clientId` and applied across all endpoints. Reported in   `X-RateLimit-Limit`, `X-RateLimit-Remaining` and `X-RateLimit-Reset`. - **Account-level** — 10 requests/minute per account, scoped to   (`clientId`, `accountId`). All covered operations for one account draw on   the same bucket — reading balances and reading positions share it — and   enforcement does not depend on the HTTP method, so updating an account   consumes the same bucket as reading it. Only enforced for Personal users,   and only for integrations it has been rolled out to — it is not yet in   force for every Personal integration. It also does not apply on every   operation that documents a 429 below. Where it applies it is reported in   `X-RateLimit-Account-Limit`, `X-RateLimit-Account-Remaining` and   `X-RateLimit-Account-Reset`. Do not read the absence of those headers as   proof the limit is off — some configurations omit the rate limit headers   while still enforcing the limit, so header absence tells you nothing   about your allowance.  On a 429, `X-RateLimit-Remaining: 0` means you hit the customer-level limit and `X-RateLimit-Account-Remaining: 0` means the account-level one. Wait for the corresponding `*-Reset` value (seconds) before retrying, or fall back to exponential backoff with jitter.  Not every 429 is explained by those headers. A separate per-authenticated-user limit, reported in no `X-RateLimit-*` header, covers OAuth-authenticated requests and signed requests in configurations where the customer-level limit is not in effect — on the operations that use the default throttles. A few operations override those and are governed by the customer-level limit alone. The two do not stack: a signed request governed by the customer-level limit above is not additionally subject to the per-user one. If a 429 arrives with no header at zero — or with no `X-RateLimit-*` headers at all — honour `Retry-After` and back off. Treat the remaining counts as a hint, not a guarantee that the next request will succeed.  Because the customer-level limit applies everywhere, any signed request can return 429.  **OAuth-authenticated requests are an exception.** They are not subject to the customer-level limit and do not receive `X-RateLimit-Limit`, `X-RateLimit-Remaining` or `X-RateLimit-Reset` — do not wait on those headers or design around a customer-level allowance on this path. The account-level limit still applies to them on the account-data endpoints above, reported in the `X-RateLimit-Account-*` headers. On operations using the default throttles the per-user limit above applies to them as well, so an OAuth request can be rejected while the account headers still show capacity; on the few operations that override those throttles, OAuth callers have no per-user ceiling at all. Drive retries from `Retry-After` and exponential backoff with jitter rather than from the headers.  See https://docs.snaptrade.com/docs/ratelimiting. 

The version of the OpenAPI document: 1.0.0
Contact: api@snaptrade.com
=end

require 'date'
require 'time'

module SnapTrade
  # Describes a single recent order in an account. Each record here represents a single order leg. For multi-leg orders, there will be multiple records.
  class AccountOrderRecord
    # The brokerage order ID or Robinhood approval ID. Both remain valid for lookup after approval.
    attr_accessor :brokerage_order_id

    # The brokerage-assigned identifier that links all orders within a complex order (OCO, OTO, OTOCO) together. Null for non-complex orders or when the brokerage does not return a group identifier. 
    attr_accessor :brokerage_group_order_id

    # The role of this order within a complex order group (OCO, OTO, OTOCO). Null for non-complex orders. 
    attr_accessor :order_role

    # Indicates the status of an order. SnapTrade does a best effort to map brokerage statuses to statuses in this enum. Possible values include:   - AWAITING_USER_APPROVAL - The customer must approve the trade in the Robinhood app before submission. Do not resubmit.   - NONE   - PENDING   - ACCEPTED   - FAILED   - REJECTED   - CANCELED   - PARTIAL_CANCELED   - CANCEL_PENDING   - EXECUTED   - PARTIAL   - REPLACE_PENDING   - REPLACED   - EXPIRED   - QUEUED   - TRIGGERED   - ACTIVATED 
    attr_accessor :status

    attr_accessor :universal_symbol

    attr_accessor :option_symbol

    attr_accessor :quote_universal_symbol

    attr_accessor :quote_currency

    # The action describes the intent or side of a trade. This is usually `BUY` or `SELL` but can include other potential values like the following depending on the specific brokerage.   - BUY   - SELL   - BUY_COVER   - SELL_SHORT   - BUY_OPEN   - BUY_CLOSE   - SELL_OPEN   - SELL_CLOSE 
    attr_accessor :action

    # The total number of shares or contracts of the order. This should be the sum of the filled, canceled, and open quantities. Can be a decimal number for fractional shares.
    attr_accessor :total_quantity

    # The number of shares or contracts that are still open (waiting for execution). Can be a decimal number for fractional shares.
    attr_accessor :open_quantity

    # The number of shares or contracts that have been canceled. Can be a decimal number for fractional shares.
    attr_accessor :canceled_quantity

    # The number of shares or contracts that have been filled. Can be a decimal number for fractional shares.
    attr_accessor :filled_quantity

    # The price at which the order was executed. For option orders, this represents the price per share.
    attr_accessor :execution_price

    # The limit price is maximum price one is willing to pay for a buy order or the minimum price one is willing to accept for a sell order. Should only apply to `Limit` and `StopLimit` orders. For option orders, this represents the price per share.
    attr_accessor :limit_price

    # The stop price is the price at which a stop order is triggered. Should only apply to `Stop` and `StopLimit` orders. For option orders, this represents the price per share.
    attr_accessor :stop_price

    attr_accessor :trailing_stop

    # The type of order placed. The most common values are `Market`, `Limit`, `Stop`, and `StopLimit`. We try our best to map brokerage order types to these values. When mapping fails, we will return the brokerage's order type value.
    attr_accessor :order_type

    # The Time in Force type for the order. This field indicates how long the order will remain active before it is executed or expires. We try our best to map brokerage time in force values to the following. When mapping fails, we will return the brokerage's time in force value.   - `Day` - Day. The order is valid only for the trading day on which it is placed.   - `GTC` - Good Til Canceled. The order is valid until it is executed or canceled.   - `FOK` - Fill Or Kill. The order must be executed in its entirety immediately or be canceled completely.   - `IOC` - Immediate Or Cancel. The order must be executed immediately. Any portion of the order that cannot be filled immediately will be canceled.   - `GTD` - Good Til Date. The order is valid until the specified date.   - `MOO` - Market On Open. The order is to be executed at the day's opening price.   - `EHP` - Extended Hours P.M. The order is to be placed during extended hour trading, after markets close. 
    attr_accessor :time_in_force

    # The time the order was placed. This is the time the order was submitted to the brokerage.
    attr_accessor :time_placed

    # The time the order was last updated in the brokerage system. This value is not always available from the brokerage.
    attr_accessor :time_updated

    # The time the order was executed in the brokerage system. This value is not always available from the brokerage.
    attr_accessor :time_executed

    # The time the order expires. This value is not always available from the brokerage.
    attr_accessor :expiry_date

    # A unique ID for the security within SnapTrade, scoped to the brokerage account that the security belongs to. This is a legacy field and should not be used. Do not rely on this being a stable ID as it can change.
    attr_accessor :symbol

    attr_accessor :child_brokerage_order_ids

    # Attribute mapping from ruby-style variable name to JSON key.
    def self.attribute_map
      {
        :'brokerage_order_id' => :'brokerage_order_id',
        :'brokerage_group_order_id' => :'brokerage_group_order_id',
        :'order_role' => :'order_role',
        :'status' => :'status',
        :'universal_symbol' => :'universal_symbol',
        :'option_symbol' => :'option_symbol',
        :'quote_universal_symbol' => :'quote_universal_symbol',
        :'quote_currency' => :'quote_currency',
        :'action' => :'action',
        :'total_quantity' => :'total_quantity',
        :'open_quantity' => :'open_quantity',
        :'canceled_quantity' => :'canceled_quantity',
        :'filled_quantity' => :'filled_quantity',
        :'execution_price' => :'execution_price',
        :'limit_price' => :'limit_price',
        :'stop_price' => :'stop_price',
        :'trailing_stop' => :'trailing_stop',
        :'order_type' => :'order_type',
        :'time_in_force' => :'time_in_force',
        :'time_placed' => :'time_placed',
        :'time_updated' => :'time_updated',
        :'time_executed' => :'time_executed',
        :'expiry_date' => :'expiry_date',
        :'symbol' => :'symbol',
        :'child_brokerage_order_ids' => :'child_brokerage_order_ids'
      }
    end

    # Returns all the JSON keys this model knows about
    def self.acceptable_attributes
      attribute_map.values
    end

    # Attribute type mapping.
    def self.openapi_types
      {
        :'brokerage_order_id' => :'String',
        :'brokerage_group_order_id' => :'String',
        :'order_role' => :'OrderRole',
        :'status' => :'AccountOrderRecordStatus',
        :'universal_symbol' => :'AccountOrderRecordUniversalSymbol',
        :'option_symbol' => :'AccountOrderRecordOptionSymbol',
        :'quote_universal_symbol' => :'AccountOrderRecordQuoteUniversalSymbol',
        :'quote_currency' => :'AccountOrderRecordQuoteCurrency',
        :'action' => :'String',
        :'total_quantity' => :'String',
        :'open_quantity' => :'String',
        :'canceled_quantity' => :'String',
        :'filled_quantity' => :'String',
        :'execution_price' => :'Float',
        :'limit_price' => :'Float',
        :'stop_price' => :'Float',
        :'trailing_stop' => :'AccountOrderRecordTrailingStop',
        :'order_type' => :'String',
        :'time_in_force' => :'String',
        :'time_placed' => :'Time',
        :'time_updated' => :'Time',
        :'time_executed' => :'Time',
        :'expiry_date' => :'Time',
        :'symbol' => :'String',
        :'child_brokerage_order_ids' => :'AccountOrderRecordChildBrokerageOrderIds'
      }
    end

    # List of attributes with nullable: true
    def self.openapi_nullable
      Set.new([
        :'brokerage_group_order_id',
        :'order_role',
        :'universal_symbol',
        :'option_symbol',
        :'quote_universal_symbol',
        :'quote_currency',
        :'total_quantity',
        :'open_quantity',
        :'canceled_quantity',
        :'filled_quantity',
        :'execution_price',
        :'limit_price',
        :'stop_price',
        :'trailing_stop',
        :'order_type',
        :'time_updated',
        :'time_executed',
        :'expiry_date',
        :'child_brokerage_order_ids'
      ])
    end

    # Initializes the object
    # @param [Hash] attributes Model attributes in the form of hash
    def initialize(attributes = {})
      if (!attributes.is_a?(Hash))
        fail ArgumentError, "The input argument (attributes) must be a hash in `SnapTrade::AccountOrderRecord` initialize method"
      end

      # check to see if the attribute exists and convert string to symbol for hash key
      attributes = attributes.each_with_object({}) { |(k, v), h|
        if (!self.class.attribute_map.key?(k.to_sym))
          fail ArgumentError, "`#{k}` is not a valid attribute in `SnapTrade::AccountOrderRecord`. Please check the name to make sure it's valid. List of attributes: " + self.class.attribute_map.keys.inspect
        end
        h[k.to_sym] = v
      }

      if attributes.key?(:'brokerage_order_id')
        self.brokerage_order_id = attributes[:'brokerage_order_id']
      end

      if attributes.key?(:'brokerage_group_order_id')
        self.brokerage_group_order_id = attributes[:'brokerage_group_order_id']
      end

      if attributes.key?(:'order_role')
        self.order_role = attributes[:'order_role']
      end

      if attributes.key?(:'status')
        self.status = attributes[:'status']
      end

      if attributes.key?(:'universal_symbol')
        self.universal_symbol = attributes[:'universal_symbol']
      end

      if attributes.key?(:'option_symbol')
        self.option_symbol = attributes[:'option_symbol']
      end

      if attributes.key?(:'quote_universal_symbol')
        self.quote_universal_symbol = attributes[:'quote_universal_symbol']
      end

      if attributes.key?(:'quote_currency')
        self.quote_currency = attributes[:'quote_currency']
      end

      if attributes.key?(:'action')
        self.action = attributes[:'action']
      end

      if attributes.key?(:'total_quantity')
        self.total_quantity = attributes[:'total_quantity']
      end

      if attributes.key?(:'open_quantity')
        self.open_quantity = attributes[:'open_quantity']
      end

      if attributes.key?(:'canceled_quantity')
        self.canceled_quantity = attributes[:'canceled_quantity']
      end

      if attributes.key?(:'filled_quantity')
        self.filled_quantity = attributes[:'filled_quantity']
      end

      if attributes.key?(:'execution_price')
        self.execution_price = attributes[:'execution_price']
      end

      if attributes.key?(:'limit_price')
        self.limit_price = attributes[:'limit_price']
      end

      if attributes.key?(:'stop_price')
        self.stop_price = attributes[:'stop_price']
      end

      if attributes.key?(:'trailing_stop')
        self.trailing_stop = attributes[:'trailing_stop']
      end

      if attributes.key?(:'order_type')
        self.order_type = attributes[:'order_type']
      end

      if attributes.key?(:'time_in_force')
        self.time_in_force = attributes[:'time_in_force']
      end

      if attributes.key?(:'time_placed')
        self.time_placed = attributes[:'time_placed']
      end

      if attributes.key?(:'time_updated')
        self.time_updated = attributes[:'time_updated']
      end

      if attributes.key?(:'time_executed')
        self.time_executed = attributes[:'time_executed']
      end

      if attributes.key?(:'expiry_date')
        self.expiry_date = attributes[:'expiry_date']
      end

      if attributes.key?(:'symbol')
        self.symbol = attributes[:'symbol']
      end

      if attributes.key?(:'child_brokerage_order_ids')
        self.child_brokerage_order_ids = attributes[:'child_brokerage_order_ids']
      end
    end

    # Show invalid properties with the reasons. Usually used together with valid?
    # @return Array for valid properties with the reasons
    def list_invalid_properties
      invalid_properties = Array.new
      invalid_properties
    end

    # Check to see if the all the properties in the model are valid
    # @return true if the model is valid
    def valid?
      true
    end

    # Checks equality by comparing each attribute.
    # @param [Object] Object to be compared
    def ==(o)
      return true if self.equal?(o)
      self.class == o.class &&
          brokerage_order_id == o.brokerage_order_id &&
          brokerage_group_order_id == o.brokerage_group_order_id &&
          order_role == o.order_role &&
          status == o.status &&
          universal_symbol == o.universal_symbol &&
          option_symbol == o.option_symbol &&
          quote_universal_symbol == o.quote_universal_symbol &&
          quote_currency == o.quote_currency &&
          action == o.action &&
          total_quantity == o.total_quantity &&
          open_quantity == o.open_quantity &&
          canceled_quantity == o.canceled_quantity &&
          filled_quantity == o.filled_quantity &&
          execution_price == o.execution_price &&
          limit_price == o.limit_price &&
          stop_price == o.stop_price &&
          trailing_stop == o.trailing_stop &&
          order_type == o.order_type &&
          time_in_force == o.time_in_force &&
          time_placed == o.time_placed &&
          time_updated == o.time_updated &&
          time_executed == o.time_executed &&
          expiry_date == o.expiry_date &&
          symbol == o.symbol &&
          child_brokerage_order_ids == o.child_brokerage_order_ids
    end

    # @see the `==` method
    # @param [Object] Object to be compared
    def eql?(o)
      self == o
    end

    # Calculates hash code according to all attributes.
    # @return [Integer] Hash code
    def hash
      [brokerage_order_id, brokerage_group_order_id, order_role, status, universal_symbol, option_symbol, quote_universal_symbol, quote_currency, action, total_quantity, open_quantity, canceled_quantity, filled_quantity, execution_price, limit_price, stop_price, trailing_stop, order_type, time_in_force, time_placed, time_updated, time_executed, expiry_date, symbol, child_brokerage_order_ids].hash
    end

    # Builds the object from hash
    # @param [Hash] attributes Model attributes in the form of hash
    # @return [Object] Returns the model itself
    def self.build_from_hash(attributes)
      new.build_from_hash(attributes)
    end

    # Builds the object from hash
    # @param [Hash] attributes Model attributes in the form of hash
    # @return [Object] Returns the model itself
    def build_from_hash(attributes)
      return nil unless attributes.is_a?(Hash)
      attributes = attributes.transform_keys(&:to_sym)
      self.class.openapi_types.each_pair do |key, type|
        if attributes[self.class.attribute_map[key]].nil? && self.class.openapi_nullable.include?(key)
          self.send("#{key}=", nil)
        elsif type =~ /\AArray<(.*)>/i
          # check to ensure the input is an array given that the attribute
          # is documented as an array but the input is not
          if attributes[self.class.attribute_map[key]].is_a?(Array)
            self.send("#{key}=", attributes[self.class.attribute_map[key]].map { |v| _deserialize($1, v) })
          end
        elsif !attributes[self.class.attribute_map[key]].nil?
          self.send("#{key}=", _deserialize(type, attributes[self.class.attribute_map[key]]))
        end
      end

      self
    end

    # Deserializes the data based on type
    # @param string type Data type
    # @param string value Value to be deserialized
    # @return [Object] Deserialized data
    def _deserialize(type, value)
      case type.to_sym
      when :Time
        Time.parse(value)
      when :Date
        Date.parse(value)
      when :String
        value.to_s
      when :Integer
        value.to_i
      when :Float
        value.to_f
      when :Boolean
        if value.to_s =~ /\A(true|t|yes|y|1)\z/i
          true
        else
          false
        end
      when :Object
        # generic object (usually a Hash), return directly
        value
      when /\AArray<(?<inner_type>.+)>\z/
        inner_type = Regexp.last_match[:inner_type]
        value.map { |v| _deserialize(inner_type, v) }
      when /\AHash<(?<k_type>.+?), (?<v_type>.+)>\z/
        k_type = Regexp.last_match[:k_type]
        v_type = Regexp.last_match[:v_type]
        {}.tap do |hash|
          value.each do |k, v|
            hash[_deserialize(k_type, k)] = _deserialize(v_type, v)
          end
        end
      else # model
        # models (e.g. Pet) or oneOf
        klass = SnapTrade.const_get(type)
        klass.respond_to?(:openapi_one_of) ? klass.build(value) : klass.build_from_hash(value)
      end
    end

    # Returns the string representation of the object
    # @return [String] String presentation of the object
    def to_s
      to_hash.to_s
    end

    # to_body is an alias to to_hash (backward compatibility)
    # @return [Hash] Returns the object in the form of hash
    def to_body
      to_hash
    end

    # Returns the object in the form of hash
    # @return [Hash] Returns the object in the form of hash
    def to_hash
      hash = {}
      self.class.attribute_map.each_pair do |attr, param|
        value = self.send(attr)
        if value.nil?
          is_nullable = self.class.openapi_nullable.include?(attr)
          next if !is_nullable || (is_nullable && !instance_variable_defined?(:"@#{attr}"))
        end

        hash[param] = _to_hash(value)
      end
      hash
    end

    # Outputs non-array value in the form of hash
    # For object, use to_hash. Otherwise, just return the value
    # @param [Object] value Any valid value
    # @return [Hash] Returns the value in the form of hash
    def _to_hash(value)
      if value.is_a?(Array)
        value.compact.map { |v| _to_hash(v) }
      elsif value.is_a?(Hash)
        {}.tap do |hash|
          value.each { |k, v| hash[k] = _to_hash(v) }
        end
      elsif value.respond_to? :to_hash
        value.to_hash
      else
        value
      end
    end

  end

end
