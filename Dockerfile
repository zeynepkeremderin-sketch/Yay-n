FROM node:22-alpine
WORKDIR /app
COPY . .
CMD for z in *.zip; do [ -f "$z" ] && unzip -o "$z"; done; f=$(find . -name index.html | head -n 1); [ -n "$f" ] || { ls -R; exit 1; }; cd "$(dirname "$f")"; sed -n '/^..SRVBEGIN/,/^..SRVEND/p' index.html > server.js; node server.js
