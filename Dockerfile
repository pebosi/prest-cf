FROM postgrest/postgrest:v13.0.7 AS upstream

FROM alpine:3.22

RUN apk add --no-cache libpq jq

COPY --from=upstream /bin/postgrest /usr/local/bin/postgrest

COPY start.sh /usr/local/bin/start.sh
RUN chmod +x /usr/local/bin/start.sh

EXPOSE 3000

ENTRYPOINT ["/usr/local/bin/start.sh"]
