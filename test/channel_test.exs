defmodule LiveGame.ChannelTest do
  use ExUnit.Case, async: true
  alias LiveGame.Channel

  test "destaca um produto durante a live e limpa o destaque ao encerrar" do
    url = "https://loja.example/mouse"
    assert {:error, :offline} = Channel.feature(%Channel{}, "Mouse", url)
    {:ok, live} = Channel.start(%Channel{})
    assert {:error, :already_live} = Channel.start(live)
    {:ok, featured} = Channel.feature(live, "Mouse", url)
    assert featured.featured == %{title: "Mouse", url: url}
    assert Channel.finish(featured) == %Channel{}
  end

  test "rejeita produtos sem título ou link HTTPS" do
    {:ok, live} = Channel.start(%Channel{})
    assert {:error, :invalid_product} = Channel.feature(live, " ", "https://loja.example")
    assert {:error, :invalid_product} = Channel.feature(live, "Mouse", "/produto")
  end
end
