FROM node:26-alpine

WORKDIR /app
ENV NODE_ENV=production

COPY package.json package-lock.json ./
RUN npm ci --omit=dev

COPY *.ts ./

USER node
ENV HOST=0.0.0.0 PORT=8001
EXPOSE 8001

CMD ["node", "index.ts"]