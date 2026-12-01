FROM alpine:latest
RUN apk add --no-cache unzip curl ca-certificates && \
    mkdir -p /app && cd /app && \
    curl -L -o xray.zip https://github.com/XTLS/Xray-core/releases/latest/download/Xray-linux-64.zip && \
    unzip xray.zip && rm xray.zip && chmod +x xray
COPY start.sh /app/start.sh
RUN chmod +x /app/start.sh
CMD ["sh", "/app/start.sh"]
