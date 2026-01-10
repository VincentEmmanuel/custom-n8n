FROM alpine:latest AS alpine

FROM docker.n8n.io/n8nio/n8n:latest

# Copy apk and deps from Alpine stage
COPY --from=alpine /sbin/apk /sbin/apk
COPY --from=alpine /usr/lib/libapk.so* /usr/lib/
COPY --from=alpine /lib/ld-musl-* /lib/

USER root

# Install ImageMagick
RUN apk add --no-cache imagemagick

USER node
