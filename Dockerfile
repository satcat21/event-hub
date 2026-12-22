FROM node:26.15.1-alpine3.25@sha256:5f34ae846dc28d3666d2929d94301a3cf79ca946c36f467525ee869dfb171e33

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
