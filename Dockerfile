FROM node:18-slim

RUN apt-get update && apt-get install -y \
  chromium \
  chromium-driver \
  fonts-liberation \
  libnss3 \
  libatk-bridge2.0-0 \
  libxkbcommon0 \
  libgbm1 \
  libasound2 \
  libatk1.0-0 \
  libcups2 \
  libxdamage1 \
  libxrandr2 \
  libu2f-udev \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY package.json .

RUN npm install

COPY . .

EXPOSE 3000

CMD ["npm", "start"]
