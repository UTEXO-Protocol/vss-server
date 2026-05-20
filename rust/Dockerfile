FROM rust:1.85-bookworm AS builder

WORKDIR /app

RUN apt-get update && \
	apt-get install -y --no-install-recommends pkg-config libssl-dev && \
	rm -rf /var/lib/apt/lists/*

COPY . .

RUN cargo build --release -p vss-server && \
	strip target/release/vss-server

FROM debian:bookworm-slim AS runtime

RUN apt-get update && \
	apt-get install -y --no-install-recommends ca-certificates libssl3 && \
	rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY --from=builder /app/target/release/vss-server /usr/local/bin/vss-server
COPY --from=builder /app/server/vss-server-config.toml /etc/vss/vss-server-config.toml

EXPOSE 8080

ENTRYPOINT ["vss-server"]
CMD ["/etc/vss/vss-server-config.toml"]
