# Dockerfile para Easypanel com suporte a volumes e configuração local
FROM easypanel/easypanel:latest

ENV APP_PORT=8000
EXPOSE 8000

# Copia configuração local do host (opcional)
COPY ./config /app/config

# Vincula volume de dados (não necessário se usar bind mount no compose)
VOLUME ["/var/lib/easypanel"]

CMD ["sh", "-c", "easypanel start --port ${APP_PORT} --config /app/config"]
