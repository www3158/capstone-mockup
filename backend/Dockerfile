FROM node:20-bullseye-slim
WORKDIR /app
COPY server/package*.json ./
RUN npm ci
COPY server/tsconfig.json ./tsconfig.json
COPY server/src ./src
EXPOSE 3002
CMD ["npx", "tsx", "src/index.ts"]
