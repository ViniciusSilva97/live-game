# Live Game

Canais de jogos com programação, chat e vitrine de produtos durante a transmissão.

Fundação Elixir/Mix com regras de domínio em memória e testes ExUnit. Licença Apache-2.0.

## Executar

Com Elixir 1.17+ (série 1.x), execute `mix test` na raiz. Para experimentar no terminal, use `iex -S mix` e siga o [guia do usuário](docs/user/README.md).

Com Docker, execute `docker build -t live-game-test .` e `docker run --rm live-game-test`.

[Guia de desenvolvimento](docs/developer/README.md) · [Roadmap](docs/roadmap.md) · [Contexto para continuidade](docs/ai-context/current-state.md) · [Decisão de arquitetura](docs/decisions/0001-elixir.md)

## Transmitir com OBS

O [guia de ensaio](docs/user/README.md#ensaio-do-obs-ao-navegador) permite transmitir do OBS para o navegador pelo Docker Compose e testar a reprodução no celular pela rede local.
