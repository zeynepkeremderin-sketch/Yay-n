FROM node:22-alpine
WORKDIR /app
COPY . .
CMD ["sh","-c","sed -n '/^..SRVBEGIN/,/^..SRVEND/p' index.html > server.js && node server.js"]
