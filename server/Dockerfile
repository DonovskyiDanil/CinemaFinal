FROM node:18.17.1-alpine

WORKDIR /app

# Обновление пакетов Alpine
RUN apk update && apk upgrade

COPY package*.json ./
RUN npm ci --only=production

COPY . .

# Создаём небезопасного пользователя
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
USER appuser

EXPOSE 5009

CMD ["node", "server.js"]
