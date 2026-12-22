=begin
#SnapTrade

#Connect brokerage accounts to your app for live positions and trading.  ## Rate limiting  Two limits apply to requests signed with your `clientId`. The stricter one wins, and exceeding either returns `429 Too Many Requests`.  - **Customer-level** — 250 requests/minute by default, scoped to your   `clientId` and applied across all endpoints. Reported in   `X-RateLimit-Limit`, `X-RateLimit-Remaining` and `X-RateLimit-Reset`. - **Account-level** — 10 requests/minute per account, scoped to   (`clientId`, `accountId`). All covered operations for one account draw on   the same bucket — reading balances and reading positions share it — and   enforcement does not depend on the HTTP method, so updating an account   consumes the same bucket as reading it. Only enforced for Personal users,   and only for integrations it has been rolled out to — it is not yet in   force for every Personal integration. It also does not apply on every   operation that documents a 429 below. Where it applies it is reported in   `X-RateLimit-Account-Limit`, `X-RateLimit-Account-Remaining` and   `X-RateLimit-Account-Reset`. Do not read the absence of those headers as   proof the limit is off — some configurations omit the rate limit headers   while still enforcing the limit, so header absence tells you nothing   about your allowance.  On a 429, `X-RateLimit-Remaining: 0` means you hit the customer-level limit and `X-RateLimit-Account-Remaining: 0` means the account-level one. Wait for the corresponding `*-Reset` value (seconds) before retrying, or fall back to exponential backoff with jitter.  Not every 429 is explained by those headers. A separate per-authenticated-user limit, reported in no `X-RateLimit-*` header, covers OAuth-authenticated requests and signed requests in configurations where the customer-level limit is not in effect — on the operations that use the default throttles. A few operations override those and are governed by the customer-level limit alone. The two do not stack: a signed request governed by the customer-level limit above is not additionally subject to the per-user one. If a 429 arrives with no header at zero — or with no `X-RateLimit-*` headers at all — honour `Retry-After` and back off. Treat the remaining counts as a hint, not a guarantee that the next request will succeed.  Because the customer-level limit applies everywhere, any signed request can return 429.  **OAuth-authenticated requests are an exception.** They are not subject to the customer-level limit and do not receive `X-RateLimit-Limit`, `X-RateLimit-Remaining` or `X-RateLimit-Reset` — do not wait on those headers or design around a customer-level allowance on this path. The account-level limit still applies to them on the account-data endpoints above, reported in the `X-RateLimit-Account-*` headers. On operations using the default throttles the per-user limit above applies to them as well, so an OAuth request can be rejected while the account headers still show capacity; on the few operations that override those throttles, OAuth callers have no per-user ceiling at all. Drive retries from `Retry-After` and exponential backoff with jitter rather than from the headers.  See https://docs.snaptrade.com/docs/ratelimiting. 

The version of the OpenAPI document: 1.0.0
Contact: api@snaptrade.com
=end

require 'spec_helper'
require 'json'

# Unit tests for SnapTrade::ReferenceDataApi
describe 'ReferenceDataApi' do
  before do
    # run before each test
    @api_instance = SnapTrade::ReferenceDataApi.new
  end

  after do
    # run after each test
  end

  describe 'test an instance of ReferenceDataApi' do
    it 'should create an instance of ReferenceDataApi' do
      expect(@api_instance).to be_instance_of(SnapTrade::ReferenceDataApi)
    end
  end

  # unit tests for get_partner_info
  # Get Client Info
  # Returns configurations for your SnapTrade Client ID, including allowed brokerages and data access.
  # @param [Hash] opts the optional parameters
  # @return [PartnerData]
  describe 'get_partner_info test' do
    it 'should work' do
      # assertion here. ref: https://www.relishapp.com/rspec/rspec-expectations/docs/built-in-matchers
    end
  end

  # unit tests for get_stock_exchanges
  # Get exchanges
  # Returns a list of all supported Exchanges.
  # @param [Hash] opts the optional parameters
  # @return [Array<Exchange>]
  describe 'get_stock_exchanges test' do
    it 'should work' do
      # assertion here. ref: https://www.relishapp.com/rspec/rspec-expectations/docs/built-in-matchers
    end
  end

  # unit tests for get_symbols
  # Search symbols
  # Returns a list of Universal Symbol objects that match the given query. The matching takes into consideration both the ticker and the name of the symbol. Only the first 20 results are returned. 
  # @param [Hash] opts the optional parameters
  # @option opts [SymbolQuery] :symbol_query 
  # @return [Array<UniversalSymbol>]
  describe 'get_symbols test' do
    it 'should work' do
      # assertion here. ref: https://www.relishapp.com/rspec/rspec-expectations/docs/built-in-matchers
    end
  end

  # unit tests for get_symbols_by_ticker
  # Get symbol detail
  # Returns the Universal Symbol object specified by the ticker or the Universal Symbol ID. When a ticker is specified, the first matching result is returned. We largely follow the [Yahoo Finance ticker format](https://help.yahoo.com/kb/SLN2310.html)(click on \&quot;Yahoo Finance Market Coverage and Data Delays\&quot;). For example, for securities traded on the Toronto Stock Exchange, the symbol has a &#39;.TO&#39; suffix. For securities traded on NASDAQ or NYSE, the symbol does not have a suffix. Share classes and preferred series use SnapTrade&#39;s canonical dotted form: use &#x60;HBND.U.TO&#x60; (not Yahoo&#39;s &#x60;HBND-U.TO&#x60;), &#x60;FTN.PR.A.TO&#x60; (not &#x60;FTN-PA.TO&#x60;), and &#x60;ECF.PRA&#x60; (not &#x60;ECF-P-A&#x60;). Please use the ticker with the proper suffix and canonical share-class notation for the best results. 
  # @param query The ticker or Universal Symbol ID to look up the symbol with.
  # @param [Hash] opts the optional parameters
  # @return [UniversalSymbol]
  describe 'get_symbols_by_ticker test' do
    it 'should work' do
      # assertion here. ref: https://www.relishapp.com/rspec/rspec-expectations/docs/built-in-matchers
    end
  end

  # unit tests for list_all_brokerage_authorization_type
  # Get all brokerage authorization types
  # Returns a list of all defined Brokerage authorization Type objects.
  # @param [Hash] opts the optional parameters
  # @option opts [String] :brokerage Comma separated value of brokerage slugs
  # @return [Array<BrokerageAuthorizationTypeReadOnly>]
  describe 'list_all_brokerage_authorization_type test' do
    it 'should work' do
      # assertion here. ref: https://www.relishapp.com/rspec/rspec-expectations/docs/built-in-matchers
    end
  end

  # unit tests for list_all_brokerage_instruments
  # Get brokerage instruments
  # Returns the instruments available for a given brokerage. Brokerages without a catalog return an empty list. Derivative listings can have a native contract ticker and a null &#x60;universal_symbol_id&#x60;. Use the exact native ticker when placing a futures order. 
  # @param slug A short, unique identifier for the brokerage. It is usually the name of the brokerage in capital letters and will never change.
  # @param [Hash] opts the optional parameters
  # @return [BrokerageInstrumentsResponse]
  describe 'list_all_brokerage_instruments test' do
    it 'should work' do
      # assertion here. ref: https://www.relishapp.com/rspec/rspec-expectations/docs/built-in-matchers
    end
  end

  # unit tests for list_all_brokerages
  # Get brokerages
  # Returns a list of all defined Brokerage objects.
  # @param [Hash] opts the optional parameters
  # @return [Array<Brokerage>]
  describe 'list_all_brokerages test' do
    it 'should work' do
      # assertion here. ref: https://www.relishapp.com/rspec/rspec-expectations/docs/built-in-matchers
    end
  end

  # unit tests for list_institution_instruments
  # List institution instruments
  # Returns the instruments an institution lists, and whether each one can be traded, traded in fractional units, or traded outside regular hours. This endpoint is intended to replace &#x60;GET /brokerages/{slug}/instruments&#x60;.  Each &#x60;instrument&#x60; uses the same schema as the positions and orders endpoints. Its &#x60;id&#x60; is the universal symbol ID, or for a future or futures option the ID of the contract. An instrument appears once per institution. Results are paginated and in a stable order.  A &#x60;null&#x60; value in &#x60;trading&#x60; means the institution doesn&#39;t tell us, never that trading is not allowed. Values are refreshed daily for most institutions, so they don&#39;t reflect short-lived trading halts. New sessions, kinds and statuses may be added over time, so ignore any you don&#39;t recognize.  &#x60;trading&#x60; describes a standard individual account. Other account types can be more restricted. For example, Robinhood crypto can&#39;t be traded in IRAs.  Futures are listed for tastytrade, TradeStation and Webull. Each one is a dated contract with a normalized &#x60;symbol&#x60; such as &#x60;ESM26&#x60;. Continuous contracts are not included. Use &#x60;GET /brokerages/{slug}/instruments&#x60; to look up the institution&#39;s own futures tickers.  Futures options are listed for tastytrade. Each one is returned with its underlying futures contract.  Instruments we haven&#39;t matched to a universal symbol are not included yet. Institutions without a catalog return an empty list. 
  # @param slug The institution&#39;s &#x60;slug&#x60; from &#x60;GET /institutions&#x60;.
  # @param [Hash] opts the optional parameters
  # @option opts [String] :kind Only return instruments of this kind.
  # @option opts [Integer] :offset An integer that specifies the starting point of the paginated results. Default is 0.
  # @option opts [Integer] :limit An integer that specifies the maximum number of instruments to return. Default and maximum of 1000.
  # @return [PaginatedInstitutionInstruments]
  describe 'list_institution_instruments test' do
    it 'should work' do
      # assertion here. ref: https://www.relishapp.com/rspec/rspec-expectations/docs/built-in-matchers
    end
  end

  # unit tests for list_institutions
  # List institutions
  # Returns the public catalog of institutions SnapTrade supports and what each one supports. The response is the same for every caller and needs no authentication. To list the brokerages a specific Client ID can connect to right now, use &#x60;GET /brokerages&#x60; instead.  A &#x60;null&#x60; field means the information is not documented yet, never that the institution lacks it. New fields and new enum values may be added over time, so ignore any you don&#39;t recognize. 
  # @param [Hash] opts the optional parameters
  # @return [Array<Institution>]
  describe 'list_institutions test' do
    it 'should work' do
      # assertion here. ref: https://www.relishapp.com/rspec/rspec-expectations/docs/built-in-matchers
    end
  end

  # unit tests for symbol_search_user_account
  # Search account symbols
  # Returns a list of Universal Symbol objects that match the given query. The matching takes into consideration both the ticker and the name of the symbol. Only the first 20 results are returned.  The search results are further limited to the symbols supported by the brokerage for which the account is under. 
  # @param user_id 
  # @param user_secret 
  # @param account_id 
  # @param [Hash] opts the optional parameters
  # @option opts [SymbolQuery] :symbol_query 
  # @return [Array<UniversalSymbol>]
  describe 'symbol_search_user_account test' do
    it 'should work' do
      # assertion here. ref: https://www.relishapp.com/rspec/rspec-expectations/docs/built-in-matchers
    end
  end

end
