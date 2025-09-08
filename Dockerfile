FROM node:18

WORKDIR /app

COPY package*.json ./
COPY server.js ./
COPY .env ./
RUN npm install

COPY index.html ./public/index.html

EXPOSE 3000
CMD ["node", "server.js"]
