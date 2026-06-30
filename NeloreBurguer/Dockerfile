FROM node:20

WORKDIR /app

COPY package*.json ./
# package-lock.json esta dessincronizado do package.json (faltam pacotes
# opcionais @emnapi/* das deps nativas do Expo/RN); 'npm install' tolera
# isso sem precisar reescrever o lock file do projeto.
RUN npm install

COPY . .

EXPOSE 5173

CMD ["npm", "run", "dev:web"]
