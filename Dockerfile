FROM ghcr.io/xtls/xray-core:latest AS core
FROM alpine:3.22
RUN apk add --no-cache ca-certificates tzdata
COPY --from=core /usr/local/bin/xray /usr/local/bin/xray
COPY --from=core /usr/local/share/xray /usr/local/share/xray
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh
EXPOSE 3000
ENTRYPOINT ["/bin/sh", "/entrypoint.sh"]
