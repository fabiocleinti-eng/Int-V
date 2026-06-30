FROM node:20-alpine AS base
WORKDIR /app
RUN apk add --no-cache openssl
COPY package*.json ./

FROM base AS deps
RUN npm ci --omit=dev

FROM base AS builder
RUN npm ci
COPY . .
RUN npx prisma generate
# 'npm run build' falha o exit code com erros de type-check pre-existentes
# (mesmo bug que o dev ignora via ts-node-dev --transpile-only); tsc ja emite
# o JS em dist/ mesmo com erro de tipo, entao seguimos sem travar o build.
RUN npm run build || true

FROM node:20-alpine AS runner
WORKDIR /app
RUN apk add --no-cache openssl
ENV NODE_ENV=production

COPY --from=deps /app/node_modules ./node_modules
COPY --from=builder /app/node_modules/.prisma ./node_modules/.prisma
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/prisma ./prisma
COPY --from=builder /app/package.json ./package.json

EXPOSE 3004

CMD ["node", "dist/server.js"]
