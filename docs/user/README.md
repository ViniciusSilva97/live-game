# Canal e vitrine

Em `iex -S mix`, experimente:

```elixir
alias LiveGame.Channel
{:ok, live} = Channel.start(%Channel{})
{:ok, live} = Channel.feature(live, "Mouse gamer", "https://loja.example/mouse")
live.featured
Channel.finish(live)
```

## Ensaio do OBS ao navegador

Na raiz do projeto, rode `docker compose up -d`. No OBS, escolha **Configurações → Transmissão → Serviço personalizado**. Use servidor `rtmp://127.0.0.1:1935` e chave `ensaio`. Configure vídeo H.264, áudio AAC e intervalo de quadros-chave de dois segundos. Inicie a transmissão e abra http://127.0.0.1:8888/ensaio/ no navegador. A playlist para players externos fica em `/ensaio/index.m3u8`. A primeira imagem pode levar alguns segmentos para aparecer.

**Teste pelo celular no Wi-Fi.** No PowerShell, defina `$env:LIVE_GAME_VIEWER_IP = "IP_LOCAL_DO_PC"` usando o endereço IPv4 da placa de rede, e rode `docker compose up -d` novamente. No celular, abra `http://IP_LOCAL_DO_PC:8888/ensaio/`. Qualquer pessoa com acesso a essa porta pode assistir. A porta de publicação continua vinculada ao próprio computador. No fim, use `docker compose down` e remova a variável com `Remove-Item Env:LIVE_GAME_VIEWER_IP`.

**Aceite do ensaio.** Mostre um relógio no OBS e compare com o relógio no momento em que a imagem aparece no celular. Anote atraso e tempo até a primeira imagem. Pare o OBS, volte a transmitir e confirme a reprodução novamente. Consulte `docker compose logs media` para distinguir ausência de sinal e incompatibilidade de codec. O endereço é de ensaio local e a chave é o nome fixo do canal. Autenticação do operador, publicação na internet e eventos de vitrine são incrementos seguintes.
