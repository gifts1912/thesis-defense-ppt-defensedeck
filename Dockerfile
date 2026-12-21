FROM node:24-alpine

WORKDIR /app

RUN npm install -g thesis-defense-ppt-defensedeck-mcp@latest

ENTRYPOINT ["defensedeck", "mcp"]
