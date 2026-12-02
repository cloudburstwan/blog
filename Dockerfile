FROM node:26-alpine AS base
LABEL authors="cloudburst"

FROM base AS installer

WORKDIR /tmp/packages
COPY package.json /tmp/packages/
COPY package-lock.json /tmp/packages/
RUN npm ci

FROM base AS builder

WORKDIR /tmp/built-application
COPY --from=installer /tmp/packages/node_modules /tmp/built-application/
COPY . /tmp/built-application/
RUN npm run build

FROM caddy:2

COPY --from=builder /tmp/built-application/dist /var/www/blog/
COPY Caddyfile /etc/caddy/Caddyfile