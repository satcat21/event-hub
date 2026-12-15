FROM node:26.15.0-alpine3.25@sha256:86e5f875d14818ce8131f24a3e8936c20694140045b8f03b645e60534852424e

ENV NODE_ENV=production

WORKDIR /app

COPY package.json package-lock.json ./
RUN npm ci --omit=dev && npm cache clean --force

COPY src ./src

# Writable only where tokens are persisted; app code stays root-owned (read-only for node)
RUN mkdir -p /app/data && chown node:node /app/data

ARG PORT=4000
ENV PORT=${PORT}
EXPOSE ${PORT}

USER node

CMD ["node", "src/server.js"]
