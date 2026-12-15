# Caddy with the Cloudflare DNS plugin (for DNS-01 wildcard certificates).
# Pinned to a minor version; the weekly rebuild picks up patch releases.
ARG CADDY_VERSION=2.11

FROM caddy:${CADDY_VERSION}-builder AS builder
RUN xcaddy build --with github.com/caddy-dns/cloudflare

FROM caddy:${CADDY_VERSION}
COPY --from=builder /usr/bin/caddy /usr/bin/caddy
# Fail the build if the plugin didn't make it into the binary.
RUN caddy list-modules | grep -q '^dns.providers.cloudflare$'
