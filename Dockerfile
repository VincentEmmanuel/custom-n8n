FROM docker.n8n.io/n8nio/n8n:latest

USER root

# Install ImageMagick for image processing
RUN apk add --no-cache imagemagick

USER node
