defmodule LiveGame.Channel do
  @moduledoc "Estado de transmissão e produto destacado de um canal."
  defstruct status: :offline, featured: nil

  def start(%__MODULE__{status: :offline} = channel), do: {:ok, %{channel | status: :live}}
  def start(%__MODULE__{}), do: {:error, :already_live}

  def feature(%__MODULE__{status: :live} = channel, title, url)
      when is_binary(title) and is_binary(url) do
    case {String.trim(title), URI.new(url)} do
      {name, {:ok, %URI{scheme: "https", host: host}}}
      when name != "" and is_binary(host) and host != "" ->
        {:ok, %{channel | featured: %{title: name, url: url}}}

      _ ->
        {:error, :invalid_product}
    end
  end

  def feature(%__MODULE__{status: :offline}, _, _), do: {:error, :offline}
  def feature(%__MODULE__{}, _, _), do: {:error, :invalid_product}

  def finish(%__MODULE__{} = channel), do: %{channel | status: :offline, featured: nil}
end
