# Estado inicial

Implementado: Abra uma transmissão, destaque um produto da loja e encerre a sessão para limpar o destaque. As operações são locais e em memória.

Próximo incremento: Persistir canais e sessões e autenticar o operador. Depois, entrada de vídeo pelo OBS, reprodução no navegador e eventos de produto sincronizados com a transmissão.

O protótipo anterior e o escritório contábil possuem ciclos de desenvolvimento distintos.

O ensaio local usa um serviço de mídia MediaMTX no Compose. O OBS publica em RTMP e o navegador lê HLS. O domínio Elixir continua independente desse serviço. A próxima integração deve associar a sessão do operador ao canal persistido antes de publicar eventos de produto.
