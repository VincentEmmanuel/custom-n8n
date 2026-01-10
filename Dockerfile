FROM node:20-alpine AS imagemagick
RUN apk add --no-cache imagemagick

FROM docker.n8n.io/n8nio/n8n:latest
USER root
COPY --from=imagemagick /usr/lib/libMagick* /usr/lib/
COPY --from=imagemagick /usr/bin/convert /usr/local/bin/convert
RUN ln -s /usr/bin/convert /usr/local/bin/convert
USER node
