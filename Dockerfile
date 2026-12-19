# Лёгкие на подъём — production-образ
# Подходит для Render (Docker), Railway, Fly.io и любого VPS с Docker.
FROM node:22-alpine

WORKDIR /app

# Зависимости отдельным слоем — кэшируются, пока не изменится package-lock.json
COPY package.json package-lock.json ./
RUN npm ci

# Исходники и production-сборка клиента (tsc + vite build)
COPY . .
RUN npm run build

ENV NODE_ENV=production
EXPOSE 3001

# Один Express-процесс отдаёт и API, и собранный клиент
CMD ["npm", "start"]
