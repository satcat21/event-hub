FROM node:26.15.0-alpine3.25@sha256:df75aada7d777a1df91caffb68473c444bd6c9704280d878e6d66b4f638a58d3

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
