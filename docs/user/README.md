# Canal e vitrine

Em `iex -S mix`, experimente:

```elixir
alias LiveGame.Channel
{:ok, live} = Channel.start(%Channel{})
{:ok, live} = Channel.feature(live, "Mouse gamer", "https://loja.example/mouse")
live.featured
Channel.finish(live)
```
