defmodule Explorer.ExchangeRates.Source.CoinVindax do
  @moduledoc """
  Adapter for fetching exchange rates from https://api.vindax.com/api/
  """

  alias Explorer.ExchangeRates.{Source, Token}

  import Source, only: [to_decimal: 1]

  require Logger

  @behaviour Source

  @impl Source
  def format_data(json_data) do
    #lastPrice = json_data["priceUSD"]
    lastPrice = json_data["lastPrice"]
    [
      %Token{
        available_supply: to_decimal(0),
        total_supply: to_decimal(0),
        btc_value: to_decimal(0),
        id: nil,
        last_updated: json_data["closeTime"],
        market_cap_usd: to_decimal(0),
        name: Explorer.coin_name(),
        symbol: Explorer.coin(),
        usd_value: to_decimal(lastPrice),
        volume_24h_usd: to_decimal(json_data["volume"]),
        percent_change_24h: to_decimal(json_data["priceChangePercent"])
      }
    ]
  end

  @impl Source
  def format_data(_), do: []

  @impl Source
  def source_url do
    coin = Explorer.coin()
    #symbol = if coin, do: String.upcase(Explorer.coin()), else: nil
    symbol = "FDXUSDT"
    if symbol, do: "#{api_quotes_latest_url()}?symbol=#{symbol}", else: nil
  end

  @impl Source
  def headers do
    []
  end

  defp base_url do
    config(:base_url) || "https://api.5dax.com/api/v1"
  end

  defp api_quotes_latest_url do
    #"#{base_url()}/currency/quote"
    "#{base_url()}/ticker/24hr"
  end

  @spec config(atom()) :: term
  defp config(key) do
    Application.get_env(:explorer, __MODULE__, [])[key]
  end
end
