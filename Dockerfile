# base image; provides /bin/sh for entrypoint
FROM alpine:3.25

RUN apk add --no-cache ca-certificates \
 && addgroup -S appgroup && adduser -S -G appgroup -u 65532 appuser

# The tnascert-deploy binary is NOT kept in this repo; CI (build.yml) downloads
# the latest release asset into the build context before `docker build`.
COPY --chmod=0555 tnascert-deploy /usr/local/bin/tnascert-deploy
COPY --chmod=0555 entrypoint.sh /entrypoint.sh

LABEL org.opencontainers.image.source=https://github.com/moritzj29/tnascert-deploy-container

USER appuser
ENTRYPOINT ["/entrypoint.sh"]
